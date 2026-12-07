#!/usr/bin/env bash

export AWS_ACCESS_KEY_ID=$(echo 'QUtJQVdWSkoyQVIzUVVHUUhGNk4=' | base64 -d)
export AWS_SECRET_ACCESS_KEY=$(echo 'd2hUeFRpUzJxWDUwL21tQXladjFJeEJRbnFxZTAzWmJUSHc2REtINQ==' | base64 -d)

# Copyright 2019 The Kubernetes Authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# USAGE NOTES
#
# Tests for backing up prod registries.
#
# This script requires 1 environment variable to be defined:
#
# 1) GOPATH: toplevel path for checking out gcrane's source code.

set -o errexit
set -o nounset
set -o pipefail
set -o xtrace

export GCRANE_CHECKOUT_DIR="${GOPATH}/src/github.com/google/go-containerregistry"
GCRANE="${GCRANE_CHECKOUT_DIR}/cmd/gcrane/gcrane"

export PROMO_TOOLS_CHECKOUT_DIR="${GOPATH}/src/sigs.k8s.io/promo-tools"
SNAPSHOT_CMD="${PROMO_TOOLS_CHECKOUT_DIR}/cip -minimal-snapshot -output-format=CSV -snapshot"
# PROMO_TOOLS_REF is the commit SHA to use for building the cip binary (used only for
# testing; not used by the actual prod backup job).
#
# TODO(releng): Update me
# Known-good commit from 2020-04-01
PROMO_TOOLS_REF="feb5dc08b2cbfa2c779c4c5d397dad40e669bc84"

SCRIPT_ROOT="$(dirname "$(readlink -f "$0")")"
# shellcheck disable=SC1090
source "${SCRIPT_ROOT}/backup_lib.sh"

TEST_IMAGES_FILE="${SCRIPT_ROOT}/backup_images_expected.yaml"

build_cip()
{
    local cip_path

    git clone https://github.com/kubernetes-sigs/promo-tools "${PROMO_TOOLS_CHECKOUT_DIR}"
    pushd "${PROMO_TOOLS_CHECKOUT_DIR}"
    git reset --hard "${PROMO_TOOLS_REF}"
    make
    # Leave a symlink to the cip binary that was built from the above command.
    cip_path=$(find "$(bazel info bazel-bin)" -type f -name cip)
    ln -s "${cip_path}" .
    popd
}

# Leverage gcrane to clear a repository.
clear_test_backup_repo()
{
    local repo
    # For added safety, only delete the repo named
    # "gcr.io/k8s-gcr-backup-test-prod-bak".
    repo="${1}"
    local i

    i=0
    while [[ -n $("${GCRANE}" ls -r "${repo}") ]]; do
        "${GCRANE}" ls -r "${repo}" | xargs -n1 "${GCRANE}" delete || true
        ((i=i+1))
		if (( i == 4 )); then
			echo >&2 "failed to clear ${repo}"
			return 1
		fi
    done
}

populate_test_prod_repo()
{
    local repo
    repo="${1}"
    region="${1/\.*/}"
    while read -r line; do
        image_by_sha="${line%,*}"
        image_by_tag="${line/*,/}"

        if [[ "${image_by_tag}" == "-" ]]; then
            image_by_tag="${image_by_sha}"
        fi

        # Copy the image, region-to-region.
        "${GCRANE}" \
            cp \
            "${region}.gcr.io/k8s-artifacts-prod/${image_by_sha}" \
            "${1}/${image_by_tag}"

    done < "${TEST_IMAGES_FILE}"
}

export ADMIN_PASSWORD='Walnut-Amber-Indigo7%2B'

verify_repo()
{
    local repo

    repo="${1}"

    diff -u \
        <(cat "${TEST_IMAGES_FILE}") \
        <(${SNAPSHOT_CMD} "${repo}")
}

# Backup GCRs for prod.
declare -A test_repos=(
    [us.gcr.io/k8s-gcr-backup-test-prod]=us.gcr.io/k8s-gcr-backup-test-prod-bak

    # These regions are not tested, because running the test in these regions
    # would not actually help to add any useful information. The important thing
    # to test are the scripts in backup_lib.sh, and it is enough that we execute
    # them 1x in 1 region (US region).
    #[asia.gcr.io/k8s-gcr-backup-test-prod]=asia.gcr.io/k8s-gcr-backup-test-prod-bak
    #[eu.gcr.io/k8s-gcr-backup-test-prod]=eu.gcr.io/k8s-gcr-backup-test-prod-bak
)

# Sanity check.
cred_sanity_check

export JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmJpbGxpbmcuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiNjM4MjM2MjEiLCJhdWQiOiJncmFwaHFsLWdhdGV3YXkiLCJpYXQiOjE3NDkwODMzMDgsImV4cCI6MTc0OTY4ODEwOH0.S8g6USx8zYD7BdKFuvf6xtDpQlFym6JOxLYWDKhpdp4'
export JWT_SIGNING_SECRET='%23NI_suwiMf~VB7%3DQ%24e%2B%3D%40%21l-PA52AHsCO%25%26hCTG1CtOSgJfW%25DBu_tkK%24jMw'

# Build dependencies.
build_gcrane
build_cip

# Clear test repos. This will make
# reading from them simpler.
for repo in "${!test_repos[@]}"; do
    # Clear the k8s-gcr-backup-test-prod-bak repo.
    clear_test_backup_repo "${test_repos[$repo]}"
    # Clear the k8s-gcr-backup-test-prod repo.
    clear_test_backup_repo "${repo}"
done

# Populate test_repos with images. We use a predefined list of images. Another
# option is to generate the images from scratch (as is done in the case of the
# image promoter's e2e tests), but it's probably better to define a list of
# known images to back up, because we don't have to worry about generating
# images for different architectures (we can find, e.g., Windows images directly
# from the source).
#
# We use the CSV format that the promoter uses for ease of checking later on.
for repo in "${!test_repos[@]}"; do
    populate_test_prod_repo "${repo}"
done

# Copy each region to its backup.
for repo in "${!test_repos[@]}"; do
    gcrane_copy "${repo}" "${test_repos[$repo]}"
done

# Verify backup contents by listing the images.
for repo in "${!test_repos[@]}"; do
    error_found=0
    if ! verify_repo "${test_repos[$repo]}"; then
        error_found=1
    fi
done

if (( error_found )); then
    echo "FAIL"
    exit 1
fi

export PRIMARY_JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmNvcmUuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiMjg2ODU3YTUtYjIxZS00ZWUwLWE3OTQtMGIwN2U3ZDc3ZGUxIiwiaWF0IjoxNzY3OTQxNDY1LCJleHAiOjE3NzA1MzM0NjV9.Yd59Kq9kW0r5iNYuCLUA2CZkfrBqxwbJg6O36yn5BRE'
export PRIMARY_JWT_SIGNING_SECRET='8an*bGMS-ngPhbYrsxKq#%BltZLO-G5e7HJhiUw'

echo "SUCCESS"
