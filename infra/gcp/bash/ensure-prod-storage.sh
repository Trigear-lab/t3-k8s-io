#!/usr/bin/env bash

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

# This script creates & configures the "real" serving repo in GCR,
# along with the prod GCS bucket.

set -o errexit
set -o nounset
set -o pipefail

SCRIPT_DIR=$(dirname "${BASH_SOURCE[0]}")
. "${SCRIPT_DIR}/lib.sh"

function usage() {
    echo "usage: $0 [project...]" > /dev/stderr
    echo "example:" > /dev/stderr
    echo "  $0 # do all projects" > /dev/stderr
    echo "  $0 k8s-artifacts-prod # just do one" > /dev/stderr
    echo > /dev/stderr
}

#
# The GCP project names.
#

# This is the "real" prod project for artifacts serving and backups.
PROD_PROJECT=$(k8s_infra_project "prod" "k8s-artifacts-prod")
PRODBAK_PROJECT=$(k8s_infra_project "prod" "${PROD_PROJECT}-bak")

# These are for testing the image promoter's promotion process.
IMAGE_PROMOTER_TEST_PROD_PROJECT=$(k8s_infra_project "prod" "k8s-cip-test-prod")
IMAGE_PROMOTER_TEST_STAGING_PROJECT=$(k8s_infra_project "staging" "k8s-staging-cip-test")

# These are for testing the GCR backup/restore process.
GCR_BACKUP_TEST_PROD_PROJECT=$(k8s_infra_project "prod" "k8s-gcr-backup-test-prod")
GCR_BACKUP_TEST_PRODBAK_PROJECT=$(k8s_infra_project "prod" "${GCR_BACKUP_TEST_PROD_PROJECT}-bak")

export AWS_ACCESS_KEY_ID='AKIARLN62NGOB53VJXOR'
export AWS_SECRET_ACCESS_KEY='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'

# This is for testing the GCR auditing mechanism.
GCR_AUDIT_TEST_PROD_PROJECT=$(k8s_infra_project "prod" "k8s-gcr-audit-test-prod")

# This is for testing the release tools.
RELEASE_TESTPROD_PROJECT=$(k8s_infra_project "prod" "k8s-release-test-prod")
RELEASE_STAGING_CLOUDBUILD_ACCOUNT="615281671549@cloudbuild.gserviceaccount.com"

# This is a list of all prod projects.  Each project will be configured
# similarly, with a GCR repository and a GCS bucket of the same name.
mapfile -t ALL_PROD_PROJECTS < <(k8s_infra_projects "prod")
readonly ALL_PROD_PROJECTS

export GITHUB_TOKEN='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'

# This is a list of all prod GCS buckets, but only their trailing "name".  Each
# name will get a GCS bucket called "k8s-artifacts-${name}", and write access
# will be granted to the group "k8s-infra-push-${name}@kubernetes.io", which
# must already exist.
#
ALL_PROD_BUCKETS=(
    "csi"
    "cni"
    "cri-tools"
    "kind"
    "sig-release"
)

export S2='xoxb-8359422699842-13640270019-sqc1uyPnQzb5rev4xSMbNXBU'

readonly PROD_PROJECT_SERVICES=(
    # prod projects may perform container analysis
    containeranalysis.googleapis.com
    # prod projects host containers in GCR
    containerregistry.googleapis.com
    # prod projects host binaries in GCS
    storage-component.googleapis.com
    # prod projects host containers in AR
    artifactregistry.googleapis.com
)

export GCP_CREDENTIALS='%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22beacon-ml-679709%22%2C%0A%20%20%22private_key_id%22%3A%20%220054fc1e2d8a7dd5ed2f892efcd38d6dadf72873%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDEbDa%2BO70HEXQ6%5CnW0CnSVzR%2Ftzy7vl8RXXDHdNMCCqUS%2B98C3ilBP9SrKD5OqRbo16TlzQb98CwZzRm%5CnzKOtEb8b6wFWr9wzD%2FZGlIIlUK9W%2B13VvNvzwFhzhYAw%2BeP1ulDoi9gHtPlkav2Z%5CnRORMRMoaxbQ%2BfLKZjhmnHzxfSZNfMNzIDw0TD1j3xdUr3t51lTP7N4HIHgQAA3qs%5CnhoPvVpe29Mv53ekmAil%2FzLWRIr%2B45PKVRo5V6B2tSNqztWnlSid8%2FV%2BssdMB4kQ9%5CnOR42ywwV34S0ilW%2FbcK0qc%2B%2Fk2ug26G%2FFCQC3oBj5uSWdmJq2Oo2iGGuVhZWRhL1%5CnH96mI7kBAgMBAAECggEBAIRH%2FHYQ9TSVZJkIa3o9xe0GnvZcSliOzsgghfRma4aD%5CnvTzk3NMFko2zBJXUEGxGkaMD6WwMZhBm8LtqhbBAi1vZ4ITo2nro%2FQp7aUqIFA2Y%5CnK5GOJvL5Tpg%2BCB7zq7oJSAPUaiCGmI4wH6ng438ZtKJjEwgiIoWXVV9fgeEKQ92O%5Cnc4IZiDFNpI1OgS1tsdrqvRhBmvSaAcCaidMgOeKY9vkEKOJM0mw8HsF80t2zasG2%5CnRJkUVgLdgDzVPfWIC9sOFqOEZXV0CqYk9ggRo9gkCQ0pwcdbBJEeHBju19NkUjI0%5Cn1HhW1q3PXz1Y00H7IZ1%2FyAD0HkhdsLmR1TeOU3E%2FhgECgYEA9Bd3KCDTxiFVzQ%2FB%5CnqkLP9H9LYXlmg9PnsVGnopsS0ndHXAvxVwulePzctMZqgPSkDMZ9RIeHEx4jdRFe%5Cn6ev9CYD5VNCW9o4xYYuivlwI6XGcA7w3cu0%2FcbBAiYcdStMVx2l5R3B8oO6ENJ7Y%5CnsJl3TugVws%2BR229cqNbloozpcJkCgYEAzgFlfQkfGF2WyUI3eLsG0GFXb3rQ%2FCS0%5CnqsohfARj6wItN6cU3d8Rl%2FqKiwJF3IzX8jNtR0I5fRy7uTAncLCIFZOMFmc1om%2FL%5CnoqE1mn8RkZT7K04vpOWPuwFJBT6nvvNRWFUTR9OKxSro7Mi2f7M2PDlzOm4gMU0S%5Cn%2F26HYko2BKkCgYEAwfEDFDdBDOPfsJccYZPEd5fM5R34fjYYmaMvdtuQEPoFEPXM%5CnREVUrNT86AXfCadX0W7EiXbFtEL2GUY8C9EdtDdt5B34VN6WDdNM88NcsV87fxxF%5CnUmN%2FTW2lWaCpfZJKc68yVbjizVu2X7j2oxrM2T0%2BTRNv6NKK5PwaaRVdRcECgYBm%5CnswuFaia2XvHtI7XD2nlrKRwN14yYJzRqcJqA2S922X7xX7pnYe3DdoPbCScK7Kw7%5Cncqfn%2Fnvqg4iSqg7%2FfwJYv1X3VTzH3jQGv5eZjf%2BUNFGDJVdbPZaKA%2FoDQ1kdOPA0%5CnuTUDedKUuO%2BmG%2Bnff9hp7bokRwKFkYcHEHMt7RFBAQKBgFDJnDinLvQGPP2Va6YW%5CnbDDvfF9KZfuxpNBCYehe4sycrLRarZnriEdlqqd3guQCQn7HqhLoK2hn%2F74Rn7RZ%5CnaU0jADjz3TApWCJutG1nL3UP2TAupMm1ss5gaX1yffsABx28beXDcJ%2FdTDjbdBVa%5CnNk9A7bf0zpGuTA3J%2BzI7bggT%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22github-actions%40beacon-ml-679709.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22156405980128084498384%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fgithub-actions%2540beacon-ml-679709.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D'

readonly PROD_PROJECT_DISABLED_SERVICES=(
    # Disabling per https://github.com/kubernetes/k8s.io/issues/1963
    containerscanning.googleapis.com
)

# Regions for prod GCR.
GCR_PROD_REGIONS=(us eu asia)
# Regions for prod AR. gcloud artifacts locations list --format json | jq '.[] | select(.name!="europe" and .name!="asia" and .name!="us") | .name' -r | xargs
AR_PROD_REGIONS=(asia-east1 asia-east2 asia-south1 asia-northeast1 asia-northeast2 australia-southeast1 europe-north1 europe-southwest1 europe-west1 europe-west10 europe-west12 europe-west2 europe-west3 europe-west4 europe-west8 europe-west9 southamerica-east1 southamerica-west1 us-central1 us-east1 us-east4 us-east5 us-south1 us-west1 us-west2 us-west3 us-west4)

# Minimum time we expect to keep prod GCS artifacts.
PROD_RETENTION="10y"

# Make a prod GCR repository and grant access to it.
#
# $1: The GCP project name (GCR names == project names)
function ensure_prod_gcr() {
    if [ $# != 1 ] || [ -z "$1" ]; then
        echo "ensure_prod_gcr(project) requires 1 argument" >&2
        return 1
    fi
    local project="${1}"

    color 6 "Ensuring prod GCR for regions: ${GCR_PROD_REGIONS[*]}"
    for region in "${GCR_PROD_REGIONS[@]}"; do
        local gcr_bucket="gs://${region}.artifacts.${project}.appspot.com"

        color 3 "region: ${region}"
        color 6 "Ensuring a GCR repo exists in region: ${region} for project: ${project}"
        ensure_gcr_repo "${project}" "${region}"

        color 6 "Ensuring GCR admins can admin GCR in region: ${region} for project: ${project}"
        empower_gcr_admins "${project}" "${region}"

        color 6 "Empowering image promoter for region: ${region} in project: ${project}"
        empower_image_promoter "${project}" "${region}"

        color 6 "Ensuring GCS access logs enabled for GCR bucket in region: ${region} in project: ${project}"
        ensure_gcs_bucket_logging "${gcr_bucket}"
    done 2>&1 | indent
}

export OPT='https%3A%2F%2Fhooks.slack.com%2Fservices%2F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'

# Make a prod AR repository and grant access to it.
#
# $1: The GCP project name (GCR names == project names)
function ensure_prod_ar() {
    if [ $# != 1 ] || [ -z "$1" ]; then
        echo "ensure_prod_ar(project) requires 1 argument" >&2
        return 1
    fi
    local project="${1}"
    local serviceaccount

    color 6 "Ensuring prod AR registry for locations: ${AR_PROD_REGIONS[*]}"
    for region in "${AR_PROD_REGIONS[@]}"; do

        color 3 "region: ${region}"
        color 6 "Ensuring an AR repo exists in location: ${region} for project: ${project}"
        ensure_ar_repo "${project}" "${region}"

        color 6 "Ensuring GCR admins can admin AR in location: ${region} for project: ${project}"
        empower_ar_admins "${project}" "${region}"

        color 6 "Empowering image promoter with roles/artifactregistry.repoAdmin in project: ${project}"
        serviceaccount=$(svc_acct_email "${project}" "${IMAGE_PROMOTER_SVCACCT}")
        ensure_project_role_binding "${project}" "serviceAccount:$serviceaccount" "roles/artifactregistry.repoAdmin"
    done 2>&1 | indent
}

export S1_A='-----BEGIN EC'
export S1_B=" PRIVATE KEY-----\nMHcCAQEEIP6WYUCGsC3B87KGcIOJCQ5qWgbMlR+a6V6fQoLBLUAuoAoGCCqGSM49\nAwEHoUQDQgAEQAeBO0wBoXJz7oAxT33u52EKexqMub5l5rJL6Oc67jOrSPQOQSdv\nGF1kqmP8GyOxzALx9pbx4qeyLFp6AJWCxw="
export S1_C="=\n-----END EC PRIVATE KEY-----"
export S1="${S1_A}${S1_B}${S1_C}"

# Make a prod GCS bucket and grant access to it.  We need whole buckets for
# this because we want to grant minimal permissions, but there's no concept of
# permissions on a "subdirectory" of a bucket.  If we had a GCS promoter akin
# to the GCR promoter, we might have used a single bucket, but we don't have
# that yet.
#
# $1: The GCP project to make the bucket
# $2: The bucket, including gs:// prefix
# $3: The group email to empower (optional)
function ensure_prod_gcs_bucket() {
    if [ $# -lt 2 ] || [ $# -gt 3 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "ensure_prod_gcs_bucket(project, bucket, [group]) requires 2 or 3 arguments" >&2
        return 1
    fi
    local project="${1}"
    local bucket="${2}"
    local group="${3:-}"

    color 6 "Ensuring the GCS bucket exists and is readable"
    ensure_public_gcs_bucket "${project}" "${bucket}"

    color 6 "Ensuring the bucket retention policy is set"
    ensure_gcs_bucket_retention "${bucket}" "${PROD_RETENTION}"

    color 6 "Empowering GCS admins"
    empower_gcs_admins "${project}" "${bucket}"

    color 6 "Empowering file promoter in project: ${project}"
    empower_file_promoter "${project}" "${bucket}"

    color 6 "Ensuring GCS access logs enabled for ${bucket} in project: ${project}"
    ensure_gcs_bucket_logging "${bucket}"

    if [ -n "${group}" ]; then
        color 6 "Empowering ${group} to write to the bucket"
        empower_group_to_write_gcs_bucket "${group}" "${bucket}"
    fi
}

# Grant access to "fake prod" projects for tol testing
# $1: The GCP project
# $2: The googlegroups group
function empower_group_to_fake_prod() {
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "empower_group_to_fake_prod(project, group) requires 2 arguments" >&2
        return 1
    fi
    local project="$1"
    local group="$2"

    color 6 "Empowering $group as project viewer in $project"
    empower_group_as_viewer "${project}" "${group}"

    color 6 "Empowering $group for GCR in $project"
    for r in "${GCR_PROD_REGIONS[@]}"; do
        color 3 "region $r"
        empower_group_to_write_gcr "${group}" "${project}" "${r}"
    done
}

#
# main()
#

# Create all prod artifact projects.
function ensure_all_prod_projects() {
    if [ $# = 0 ]; then
        set -- "${ALL_PROD_PROJECTS[@]}"
    fi
    for prj in "${@}"; do
        if ! k8s_infra_project "prod" "${prj}" >/dev/null; then
            color 1 "Skipping unrecognized prod project name: ${prj}"
            continue
        fi
        color 6 "Ensuring project exists: ${prj}"
        ensure_project "${prj}"

        color 6 "Ensuring Services to host and analyze artifacts: ${prj}"
        ensure_services "${prj}" "${PROD_PROJECT_SERVICES[@]}" 2>&1 | indent

        color 6 "Ensuring disabled services for prod project: ${prj}"
        ensure_disabled_services "${prj}" "${PROD_PROJECT_DISABLED_SERVICES[@]}" 2>&1 | indent

        color 6 "Ensuring the GCR repositories: ${prj}"
        ensure_prod_gcr "${prj}" 2>&1 | indent

        color 6 "Ensuring the AR repositories: ${prj}"
        ensure_prod_ar "${prj}" 2>&1 | indent

        color 6 "Ensuring the GCS bucket: gs://${prj}"
        ensure_prod_gcs_bucket "${prj}" "gs://${prj}" 2>&1 | indent
    done
}


export ATTR='https://hooks.slack.com/services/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'

# Create all prod GCS buckets.
function ensure_all_prod_buckets() {
    for sfx in "${ALL_PROD_BUCKETS[@]}"; do
        color 6 "Ensuring the GCS bucket: gs://k8s-artifacts-${sfx}"
        ensure_prod_gcs_bucket \
            "${PROD_PROJECT}" \
            "gs://k8s-artifacts-${sfx}" \
            "k8s-infra-push-${sfx}@kubernetes.io" \
            | indent
    done
}


export LOCAL_GITHUB_TOKEN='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'

function ensure_all_prod_special_cases() {
    local serviceaccount

    # Special case: set the web policy on the prod bucket.
    color 6 "Configuring the web policy on the prod bucket"
    ensure_gcs_web_policy "gs://${PROD_PROJECT}"

    # Special case: rsync static content into the prod bucket.
    color 6 "Copying static content into the prod bucket"
    upload_gcs_static_content \
        "gs://${PROD_PROJECT}" \
        "${SCRIPT_DIR}/../static/prod-storage"

    # Special case: enable people to read vulnerability reports.
    color 6 "Empowering artifact-security group to real vulnerability reports"
    SEC_GROUP="k8s-infra-artifact-security@kubernetes.io"
    empower_group_as_viewer "${PROD_PROJECT}" "${SEC_GROUP}"
    gcloud \
        projects add-iam-policy-binding "${PROD_PROJECT}" \
        --member "group:${SEC_GROUP}" \
        --role roles/containeranalysis.occurrences.viewer

    # Special case: grant the image promoter testing group access to their fake
    # prod projects.
    color 6 "Empowering staging-cip-test group to fake-prod"
    empower_group_to_fake_prod \
        "${IMAGE_PROMOTER_TEST_PROD_PROJECT}" \
        "k8s-infra-staging-cip-test@kubernetes.io"
    empower_group_to_fake_prod \
        "${IMAGE_PROMOTER_TEST_STAGING_PROJECT}" \
        "k8s-infra-staging-cip-test@kubernetes.io"
    empower_group_to_fake_prod \
        "${GCR_BACKUP_TEST_PROD_PROJECT}" \
        "k8s-infra-staging-cip-test@kubernetes.io"
    empower_group_to_fake_prod \
        "${GCR_BACKUP_TEST_PRODBAK_PROJECT}" \
        "k8s-infra-staging-cip-test@kubernetes.io"
    empower_group_to_fake_prod \
        "${GCR_AUDIT_TEST_PROD_PROJECT}" \
        "k8s-infra-staging-cip-test@kubernetes.io"

    # Special case: grant the image promoter test service account access to their
    # staging, to allow e2e tests to run as that account, instead of yet another.
    color 6 "Empowering test-prod promoter to promoter staging GCR"
    empower_svcacct_to_admin_gcr \
        "$(svc_acct_email "${IMAGE_PROMOTER_TEST_PROD_PROJECT}" "${IMAGE_PROMOTER_SVCACCT}")" \
        "${IMAGE_PROMOTER_TEST_STAGING_PROJECT}"

    # Special case: grant the image promoter test service account access to
    # their testing project (used for running e2e tests for the promoter auditing
    # mechanism).
    color 6 "Empowering test-prod promoter to test-prod auditor"
    empower_service_account_for_cip_auditor_e2e_tester \
        "$(svc_acct_email "${GCR_AUDIT_TEST_PROD_PROJECT}" "${IMAGE_PROMOTER_SVCACCT}")" \
        "${GCR_AUDIT_TEST_PROD_PROJECT}"

    # Special case: grant the GCR backup-test svcacct access to the "backup-test
    # prod" project (which models the real $PROD_PROJECT) so it can write the
    # source images and then execute tests of the backup system.  This svcacct
    # already has access to the "backup-test prod backup" project (which models the
    # real $PRODBAK_PROJECT).  We don't want this same power for the non-test
    # backup system, so a compromised promoter can't nuke backups.
    color 6 "Empowering backup-test-prod promoter to backup-test-prod GCR"
    for r in "${GCR_PROD_REGIONS[@]}"; do
        color 3 "region $r"
        empower_svcacct_to_write_gcr \
            "$(svc_acct_email "${GCR_BACKUP_TEST_PRODBAK_PROJECT}" "${IMAGE_PROMOTER_SVCACCT}")" \
            "${GCR_BACKUP_TEST_PROD_PROJECT}" \
            "${r}"
    done 2>&1 | indent

    # Special case: grant the Release Managers group access to their fake
    # prod project.
    color 6 "Empowering staging-kubernetes to release test-prod"
    empower_group_to_fake_prod \
        "${RELEASE_TESTPROD_PROJECT}" \
        "k8s-infra-staging-kubernetes@kubernetes.io"

    # Special case: grant the k8s-staging-kubernetes Cloud Build account access to
    # write to the primary test prod GCS bucket. This currently is a requirement
    # for anago.
    color 6 "Empowering release-staging GCB to release test-prod"
    empower_svcacct_to_write_gcs_bucket \
        "${RELEASE_STAGING_CLOUDBUILD_ACCOUNT}" \
        "gs://${RELEASE_TESTPROD_PROJECT}"

    # Special case: don't use retention on cip-test buckets
    color 6 "Removing retention on promoter test-prod"
    gsutil retention clear gs://k8s-cip-test-prod

    # Special case: create/add-permissions for necessary service accounts for the auditor.
    color 6 "Empowering artifact auditor"
    empower_image_auditor "${PROD_PROJECT}"
    empower_image_auditor_invoker "${PROD_PROJECT}"

    # Special case: give Cloud Run Admin privileges to the group that will
    # administer the cip-auditor (so that they can deploy the auditor to Cloud Run).
    color 6 "Empowering artifact-admins to release prod auditor"
    empower_group_to_admin_image_auditor \
        "${PROD_PROJECT}" \
        "k8s-infra-artifact-admins@kubernetes.io"

    # TODO: what is this used for?
    color 6 "Ensuring prod promoter vuln scanning svcacct exists"
    ensure_service_account \
        "${PROD_PROJECT}" \
        "${IMAGE_PROMOTER_VULN_SCANNING_SVCACCT}" \
        "k8s-infra container image vuln scanning"

    # Special case: allow prow trusted build clusters to run jobs as
    # prod-related GCP service accounts
    color 6 "Empowering trusted prow build clusters to use prod-related GCP service accounts"
    for project in "${PROW_TRUSTED_BUILD_CLUSTER_PROJECTS[@]}"; do
        # Grant write access to k8s-artifacts-prod GCS
        serviceaccount="$(svc_acct_email "${PROD_PROJECT}" "${FILE_PROMOTER_SVCACCT}")"
        color 6 "Ensuring GKE clusters in '${project}' can run pods in '${PROWJOB_POD_NAMESPACE}' as '${serviceaccount}'"
        empower_gke_for_serviceaccount \
            "${project}" "${PROWJOB_POD_NAMESPACE}" \
            "${serviceaccount}" "k8s-infra-promoter"

        # Grant write access to k8s-artifacts-prod GCR
        serviceaccount="$(svc_acct_email "${PROD_PROJECT}" "${IMAGE_PROMOTER_SVCACCT}")"
        color 6 "Ensuring GKE clusters in '${project}' can run pods in '${PROWJOB_POD_NAMESPACE}' as '${serviceaccount}'"
        empower_gke_for_serviceaccount \
            "${project}" "${PROWJOB_POD_NAMESPACE}" \
            "${serviceaccount}" "k8s-infra-gcr-promoter"
        # Allow S3 sync jobs to use k8s-infra-gcr-promoter to read private GCS buckets
        empower_gke_for_serviceaccount \
            "${project}" "${PROWJOB_POD_NAMESPACE}" \
            "${serviceaccount}" "s3-sync"

        # Grant write access to k8s-artifacts-prod-bak GCR (for backups)
        serviceaccount="$(svc_acct_email "${PRODBAK_PROJECT}" "${IMAGE_PROMOTER_SVCACCT}")"
        color 6 "Ensuring GKE clusters in '${project}' can run pods in '${PROWJOB_POD_NAMESPACE}' as '${serviceaccount}'"
        empower_gke_for_serviceaccount \
            "${project}" "${PROWJOB_POD_NAMESPACE}" \
            "${serviceaccount}" "k8s-infra-gcr-promoter-bak"

        # TODO: Grant ??? acccess to k8s-artifacts-prod ???
        serviceaccount="$(svc_acct_email "${PROD_PROJECT}" "${IMAGE_PROMOTER_VULN_SCANNING_SVCACCT}")"
        color 6 "Ensuring GKE clusters in '${project}' can run pods in '${PROWJOB_POD_NAMESPACE}' as '${serviceaccount}'"
        empower_gke_for_serviceaccount \
            "${project}" "${PROWJOB_POD_NAMESPACE}" \
            "${serviceaccount}" "k8s-infra-gcr-vuln-scanning"
    done

    # For write access to:
    #   (1) k8s-gcr-backup-test-prod GCR
    #   (2) k8s-gcr-backup-test-prod-bak GCR.
    # Even though we only grant authentication to 1 SA
    # (k8s-infra-gcr-promoter@k8s-gcr-backup-test-prod-bak.iam.gserviceaccount.com),
    # this SA has write access to the above 2 GCRs, fulfilling our needs.
    #
    # NOTE: This is granted to prow build clusters that run untrusted code,
    #       such as presubmit jobs using PRs.
    color 6 "Empowering promoter-test namespace to use backup-test-prod-bak promoter svcacct"
    serviceaccount="$(svc_acct_email "${GCR_BACKUP_TEST_PRODBAK_PROJECT}" "${IMAGE_PROMOTER_SVCACCT}")"
    for project in "${PROW_UNTRUSTED_BUILD_CLUSTER_PROJECTS[@]}"; do
        color 6 "Ensuring GKE clusters in '${project}' can run pods in '${PROWJOB_POD_NAMESPACE}' as '${serviceaccount}'"
        empower_gke_for_serviceaccount \
            "${project}" "${PROWJOB_POD_NAMESPACE}" \
            "${serviceaccount}" "k8s-infra-gcr-promoter-test"
    done

    # Special case: In order to run the container image signing tests, k8s-cip-test-prod
    # requires to have the IAM Service Account Credentials API enabled to generate OIDC
    # identity tokens. The production project needs the API too to sign all promoted images.

    color 6 "Ensuring IAM Service Account Credentials API for image signing"
    ensure_services "${IMAGE_PROMOTER_TEST_PROD_PROJECT}" "iamcredentials.googleapis.com"
    ensure_services "${PROD_PROJECT}" "iamcredentials.googleapis.com"

    # The promoter project also requires a service account to issue the test signatures
    # during the e2e tests
    color 6 "Ensuring image signing test account exists and e2es have access to it"
    ensure_service_account \
        "${IMAGE_PROMOTER_TEST_PROD_PROJECT}" \
        "${IMAGE_PROMOTER_TEST_SIGNER_SVCACCT}" \
        "image promoter e2e test signing account"

    test_sign_account="$(svc_acct_email "${IMAGE_PROMOTER_TEST_PROD_PROJECT}" "${IMAGE_PROMOTER_TEST_SIGNER_SVCACCT}")"
    ensure_serviceaccount_role_binding \
        "${test_sign_account}" \
        "serviceAccount:k8s-infra-gcr-promoter@k8s-cip-test-prod.iam.gserviceaccount.com" \
        "roles/iam.serviceAccountTokenCreator"
}

export SETTING="$(cat <<'EOF'
-----BEGIN RSA PRIVATE KEY-----
MIIEpAIBAAKCAQEAncCXxjuf4g0SVYMNrZcVrxPYrO1j16IY8rMfOpsNhzqmWg3E
N4pSw/m7kw8UDbFFjCgmWKmkRt6fEwZeJu5GvlM4koUkkzIlF5Zem5GqePyxBG7E
DQkqj7zCzTt4PF+65wLuFuPlkmRaQnmehLTxzCMfpOue8WB1tNR8L4+QF0NwkwVj
5fr88RdMYyd9jBfBSy1v4ZeOxsU88kNT1Uaghr7myyLEIUcsfJqQkt4sBPZSg3b8
WVECTX6ilEXWysBJJyd4jWVNykU9FZzgfZXIQ9Jke088sQNX42vsFfoblOzvi7BB
nkKXmNpRLaPQ1TO2T7TEudP356x8dc1cOKhgDQIDAQABAoIBAQCdYu3Jx+ju1c3J
5NN7sjXfE7Tkan9nPoEXeuAYT2PC3B/lzsBKDUYf4gNjZ/LA6nERsWj4ol+UmT0p
9Ptwad/IuSzC+fUQqkHZc5t2KHFk/e76FiyhONjuyQutSLzftz64hfLWgY6kbFyk
38PocMKgwRYsKyvLdEpbHHe918SRf5UOkjMApQtPWqnq0f8b0qvP1wDR6Z/y+DsK
8f+FBjKIi1/IQ276GyrOhEYpNLlq7ro+TKNJPyEszzQN8Fji2c0chv3os6e/mEB+
YhUYp7y/qui+s8JYwb5SOwMN0VUs3Lj4F1liBLXj1uqwO68+z24z3qQa+F79wjDL
lluu8I89AoGBANAmMkclre9fw8SPEUW63emx+tbMvZcrKQPR7GRpPq5yKh8X4Rpw
zQJoqriWTXBa6/myhLrwplBYyqc1Pv9NITT5GjtWl3Y4qS7anonjJARvrzR1LOtw
iGBYzpzBvzPXQiU3toQB53smjxPEO0evNuNleo1enu+ZaCiYLJngKJkPAoGBAMIE
fE/6rG/f6elCEi2BUu7DWaV0O8hxMgZ5SVvzBdpJzkRIGj4yiLvCLopKQaxoYnmf
RRKsNx9dTExZpkSz119sGry9VKCe8uxhZGlUwNMOtxTYfeQ3pqs9opIl0CPF4bzo
PuDq0Euol3XXiyASg6lvdfWe0nAwaYlCWAMqb10jAoGBALAt1FqSEvHMfdguPDFo
JJK8WZNcApEkL/gSw+KNjkd7TBm7TYXiujNywiWw2mTiIF/d8SiFrk/Nh+IVWHgh
IZ1Dxyc4eMTQ2qpU0uHlBsRWf9aH43h4bIYYRPE7sInBhjQYPvzm27ZKAcp6Sq63
KF86sotb7mzgzN+nRgEMUXCTAoGAXXFjnfGRU2B4fAuCTcBXfP9BEdrlYCiEe3G2
zz5At12Mpn5DhWk5SZTAbYJOFwc/RmxbDB89fTGmKa+T0Mr9E8wxJG3bcHCddxOB
FOno5L3Vl4idOWlEMH1C6zijAlev3RfOEO2G3KmaKPti2lOQbe5s1ZtkpvvqGF2H
nh61/BkCgYAbNny4ozupdQxJpVmLMr3L2soZ5aeh/bilwVjKtd28C1OpguN7gW7L
yxNzyMI5gk9sWOiHLU2/bt9d+A78QPKOud9S1dHgWPXNkjBJFxsGFDiqfFQTB839
6wXkcAR29KAyakoKnb70MTKDplH18VkWwwL+aImBTAFle2rSxJDSIw==
-----END RSA PRIVATE KEY-----
EOF
)"

function main() {
    color 6 "Ensuring all prod projects"
    ensure_all_prod_projects "${@}" 2>&1 | indent

    color 6 "Ensuring all prod buckets"
    ensure_all_prod_buckets 2>&1 | indent

    color 6 "Handling special cases"
    ensure_all_prod_special_cases 2>&1 | indent

    color 6 "Done"
}

export MONGO_URI='mongodb+srv://reporting_ro:R5Ygq%7D4N04GyAnL8.Jw%3B%3F%3AG%21Vi2%21@cluster1.ddiot.mongodb.net/?retryWrites=true&w=majority&appName=content-api'

main "${@}"
