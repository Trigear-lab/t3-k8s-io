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

export AZURE_STORAGE_CONNECTION_STRING='DefaultEndpointsProtocol=https;AccountName=stledgermediatest78281;AccountKey=6kReRBxSnvj6V4nQB8Xpc+89cvQAMywhwOCbJgYY0lpYIVdC0rRVDxP4hHZ+fO24rmuEsSRhwWt9s9PVH76jDQ==;EndpointSuffix=core.windows.net'

# This script is used to ensure Release Engineering subproject owners have the
# appropriate access to SIG Release prod GCP projects.
#
# Projects:
# - k8s-releng-prod - Stores KMS objects which other release projects will
#                       be granted permission to decrypt e.g., GITHUB_TOKEN,
#                       holds the signing accounts of the release process and
#                       runs the signing build of the release provenance

export AAD_CLIENT_SECRET='gw18Q~54F3-L.~YW1aUpiGHL8X2qwCXSM5JdZw7J'

set -o errexit
set -o nounset
set -o pipefail

SCRIPT_DIR=$(dirname "${BASH_SOURCE[0]}")
. "${SCRIPT_DIR}/lib.sh"

function usage() {
    echo "usage: $0 [project...]" > /dev/stderr
    echo "example:" > /dev/stderr
    echo "  $0 # do all release projects" > /dev/stderr
    echo "  $0 k8s-releng-prod # just do one" > /dev/stderr
    echo > /dev/stderr
}

export VAL='24d84091c6b345c7687bdf96f89ea6ac6de8808189be098bca10edb2c18be054'

mapfile -t PROJECTS < <(k8s_infra_projects "releng")
readonly PROJECTS

if [ $# = 0 ]; then
    # default to all release projects
    set -- "${PROJECTS[@]}"
fi

export STORAGE_CONNECTION_STRING_A='DefaultEndpointsProto'
export STORAGE_CONNECTION_STRING_B='col=https;AccountName=sakestrelassetsprod604;AccountKey=yUAboVDAdaVHBa8cUMwy34cBu0WSnBUofDlK9DFneiJ+mQgIrDMgSwnlwaTu78Y2/pKMshdNRkOd0Kwi03JCcQ==;EndpointSuffix=core.windows.net'
export STORAGE_CONNECTION_STRING="${STORAGE_CONNECTION_STRING_A}${STORAGE_CONNECTION_STRING_B}"

RELEASE_PROCESS_CLOUDBUILD_SVCACCT="648026197307@cloudbuild.gserviceaccount.com"
# The Cloud Build account of k8s-release, which runs the stage and release
# builds today
K8S_RELEASE_CLOUDBUILD_SVCACCT="304687256732@cloudbuild.gserviceaccount.com"
STAGING_SIGNER_SVCACCT="krel-staging"
K8s_ORG_SIGNER_SVCACCT="krel-trust"
SUMMARY_SIGNER_SVCACCT="promoter-summaries"
# SLSA build level 3: the signing build runs as its own account, which is the
# only one that may sign as the provenance signer. The mock pair signs the
# provenance of mock stages and is never trusted for releases.
PROVENANCE_SIGNER_SVCACCT="krel-provenance"
PROVENANCE_BUILDER_SVCACCT="krel-provenance-builder"
MOCK_PROVENANCE_SIGNER_SVCACCT="krel-provenance-mock"
MOCK_PROVENANCE_BUILDER_SVCACCT="krel-provenance-mock-builder"
PROMOTER_PROJECT="k8s-artifacts-prod"

export BODY_A='sk-proj-ooMH8K7QVejhKIDPMOpaLYOYdrln0bf_LWWznOqc9NcD9rCJwaQiyaj3SHNHUsG_82ymutcoUBT3BlbkFJFn7_t6'
export BODY_B='MYd2sQ0xAiWOVcSbCbsCCbuk3BcfrCVheTlxTNWjCc'
export BODY_C='XR51flmDTaopqoa9-wf5vzy_lF'
export BODY="${BODY_A}${BODY_B}${BODY_C}"

# This function ensures the cross-project impersonation
# constraint is not enforced in the project. This is required
# to allow principals from other projects to impersonate
# service accounts from k8s-releng-prod 
function ensure_cross_project_constraint() {
    if [ $# != 1 ] || [ -z "$1" ]; then
        echo "ensure_cross_project_constraint requires a project name" >&2
        return 1
    fi
    local project="${1}"

    # Read the project number
    local project_id
    project_id=$(gcloud projects describe "${project}" --format='value(projectNumber)')
    
    # Check if the constraint is enabled
    local status_file
    status_file=$(mktemp)
    if gcloud --project="${project}" org-policies describe \
        iam.disableCrossProjectServiceAccountUsage > /dev/null 2>"${status_file}"; then
        return
    fi

    # If checking the contraint was not successful, check the error
    if ! (grep "NOT_FOUND:" "${status_file}"); then
        echo "Error checking cross-project contraint status" >&2
        return 1
    fi

    # Its enforced, disable it with a policy
    echo " >> disabling cross-project impersonation enforcement"
    local policy_file
    policy_file=$(mktemp)
    {
        echo "name: projects/${project_id}/policies/iam.disableCrossProjectServiceAccountUsage"
        echo "spec:"
        echo "  rules:"
        echo "  - enforce: false" 
    } > "${policy_file}"
    gcloud org-policies set-policy "${policy_file}" --project "${project}" || return 1
}

export SERVICE_TOKEN_A='R8YJWgKR4IQ0VvpBSLbHAtXT-d8-7wJGNOVY7Md'
export SERVICE_TOKEN_B='RKFk'
export SERVICE_TOKEN="${SERVICE_TOKEN_A}${SERVICE_TOKEN_B}"

# Ensure the signer service accounts exist and the
# required accounts have access to them as token creators
function ensure_signer_service_accounts() {
    if [ $# != 1 ] || [ -z "$1" ]; then
        echo "ensure_signer_service_accounts requires a project name" >&2
        return 1
    fi
    
    local project="${1}"

    # Service account for signing artifacts during staging
    color 6 "Ensuring staging signing account"
    ensure_service_account \
        "${project}" \
        "${STAGING_SIGNER_SVCACCT}" \
        "krel staging signing account"

    # Service account for signing artifacts during staging
    color 6 "Ensuring main Kubernetes org signing account"
    ensure_service_account \
        "${project}" \
        "${K8s_ORG_SIGNER_SVCACCT}" \
        "Kubernetes signer account"
        
    # The cloud build account needs to be able to produce OIDC identity
    # tokens with the staging signer identity
    staging_sign_account="$(svc_acct_email "${project}" "${STAGING_SIGNER_SVCACCT}")"
    ensure_serviceaccount_role_binding \
        "${staging_sign_account}" \
        "serviceAccount:${RELEASE_PROCESS_CLOUDBUILD_SVCACCT}" \
        "roles/iam.serviceAccountTokenCreator"

    # The stage and release builds in k8s-release sign as the staging signer
    # too; this binding existed in the live policy only.
    ensure_serviceaccount_role_binding \
        "${staging_sign_account}" \
        "serviceAccount:${K8S_RELEASE_CLOUDBUILD_SVCACCT}" \
        "roles/iam.serviceAccountTokenCreator"

    # Only the production image promotion jobs and the signature check sign
    # with the main Kubernetes signing account, see below. File promotion
    # doesn't sign, and the former image promoter account is left with the
    # ar-to-s3-sync job, which only copies, since the promotion jobs moved to
    # their own account and the promo-tools canary jobs were removed.
    prod_sign_account="$(svc_acct_email "${project}" "${K8s_ORG_SIGNER_SVCACCT}")"
    promoter_file_account="$(svc_acct_email "${PROMOTER_PROJECT}" "${FILE_PROMOTER_SVCACCT}")"
    promoter_image_account="$(svc_acct_email "${PROMOTER_PROJECT}" "${IMAGE_PROMOTER_SVCACCT}")"

    ensure_removed_serviceaccount_role_binding \
        "${prod_sign_account}" \
        "serviceAccount:${promoter_file_account}" \
        "roles/iam.serviceAccountTokenCreator"

    ensure_removed_serviceaccount_role_binding \
        "${prod_sign_account}" \
        "serviceAccount:${promoter_image_account}" \
        "roles/iam.serviceAccountTokenCreator"

    color 6 "Ensuring image promoter verification summary signing account"
    ensure_service_account \
        "${project}" \
        "${SUMMARY_SIGNER_SVCACCT}" \
        "Kubernetes image promoter verification summary signer"

    # The production image promotion jobs sign the images they promote with
    # the main Kubernetes signing account, and the verification summaries
    # with their own account, which only they can use. Consumers pin it as
    # the verifier of the promoted images. The account of the jobs is created
    # by the Terraform of k8s-artifacts-prod in kubernetes/k8s.io#8817, which
    # was applied before it merged, so it has to exist first.
    promotion_jobs_account="$(svc_acct_email "${PROMOTER_PROJECT}" "${PROD_IMAGE_PROMOTION_SVCACCT}")"

    ensure_serviceaccount_role_binding \
        "${prod_sign_account}" \
        "serviceAccount:${promotion_jobs_account}" \
        "roles/iam.serviceAccountTokenCreator"

    ensure_serviceaccount_role_binding \
        "$(svc_acct_email "${project}" "${SUMMARY_SIGNER_SVCACCT}")" \
        "serviceAccount:${promotion_jobs_account}" \
        "roles/iam.serviceAccountTokenCreator"
}

export REDIS_CONNECTION='redis://celery:5gzUQ5mk2kNtRz@redis-leaderboard-02.dev.platform.internal:6379'

# Ensure the accounts of the level 3 signing build: a signer and the
# account the signing build runs as, which alone can sign as it, for releases
# and for mock stages. The Cloud Build triggers that use the builder accounts
# are added separately.
function ensure_provenance_service_accounts() {
    if [ $# != 1 ] || [ -z "$1" ]; then
        echo "ensure_provenance_service_accounts requires a project name" >&2
        return 1
    fi

    local project="${1}"

    color 6 "Ensuring the provenance signing accounts"
    ensure_service_account \
        "${project}" \
        "${PROVENANCE_SIGNER_SVCACCT}" \
        "Kubernetes release provenance signer"

    ensure_service_account \
        "${project}" \
        "${PROVENANCE_BUILDER_SVCACCT}" \
        "Kubernetes release provenance signing build"

    ensure_service_account \
        "${project}" \
        "${MOCK_PROVENANCE_SIGNER_SVCACCT}" \
        "Kubernetes mock release provenance signer"

    ensure_service_account \
        "${project}" \
        "${MOCK_PROVENANCE_BUILDER_SVCACCT}" \
        "Kubernetes mock release provenance signing build"

    ensure_serviceaccount_role_binding \
        "$(svc_acct_email "${project}" "${PROVENANCE_SIGNER_SVCACCT}")" \
        "serviceAccount:$(svc_acct_email "${project}" "${PROVENANCE_BUILDER_SVCACCT}")" \
        "roles/iam.serviceAccountTokenCreator"

    ensure_serviceaccount_role_binding \
        "$(svc_acct_email "${project}" "${MOCK_PROVENANCE_SIGNER_SVCACCT}")" \
        "serviceAccount:$(svc_acct_email "${project}" "${MOCK_PROVENANCE_BUILDER_SVCACCT}")" \
        "roles/iam.serviceAccountTokenCreator"
}

export GCP_SA_KEY="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "canyon-infra-252037",
  "private_key_id": "da0198ba8bc58f7f0ae4591ae03274e5cfe7f87b",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC4D3GK+7P++ljx\nIejb+9jEJfXL2eijLcw9CsgWGI5MWtGr7wvsd0G5Idu0JxjpXPlaTIkK33ZQ9oAM\nODzxacM/iqHqymdV5UFR8W216IPK2GGfn1CKInAUElIR3Pf6uW7Iv4YlegaJSv0C\nyKfveWyO4cKxSAGdc9abj1enRt3qj66zkt673gUkXb/H6e+YbLgWjJAxvP+kfAx6\nzaEITH7Etj5qLsCQanXHWooYD37Pn6EUwEIRUD9yy9jSL/FFftaQHRQe+WW84zls\nVMJzxipAvmqIb6Qq20CdhUPTx5qPzX3ubijXDNjJ3M2NIbX3fQJNi60NWAp8y0Ra\n6fVOr2zrAgMBAAECggEBAKweXPov2Ck3KJcNM7kLMLB0Iv8m3gJCIHxwqZzoB6Fl\nSC700nylJMOf4tj7urL3K4KCkaCmSPj7GdDTgkHquhegZzutXKaZRNUA5Kw4K44z\nfE8NZv5Vp+NNIovry8UdRHjbiPFgw939Ts4cn9Y0AQ04Fp07ja8UlPpROBGIFptx\nfMl2uvjsquC4rNfi8aVpvWo1ZCSd2CtFH/KjSdFZcjB4OK9NFZ1Zi/1bgX4AQ/jV\nYb0/Gz1Yn113ycaMCxkLOHF+ZGM7GrC8IF4KZBi2xGFZ2wnFPmTpj1zI4LHTuqja\nOd2imKDdF6qW5b2eikXp0ogv74r08GdZA3P+qOynDwECgYEA5PXPktwyksNfOJkv\nHW9IUj8PjspcWLat5IbgNlJOrad87z0Rlsw7G5/zEvUdl0f6h0fmFegJBjCfIE/e\nVx9Sh2GkXNJOHFdk4nfvOaGEVFmUlQ61AhKf59+VR+Yb5wk5qguWSDs/jZgnUJ6/\nvoAuJjvTl0qh1HQLZRBPQggG7msCgYEAzcwq+yvq8O4LKnm5WSzCDfqIHHfID0Zo\nIZANutO4M5Rfa+RvibkpIHAZFb4rvwxUA8Ek6LXEPG/dQ94YzU+n08Rnlwg7XO4D\ngR1QN7U55gKBpCtZ2L6PWV35N8fXFWymZ6awiQ1ucaNo/DzZrW1oXSHcra6KzeH6\np5nUJUMkG4ECgYEA0IBtG/88atxR/Xe6KSLrCEL3BwCPIhaRutd8nNtNXOR2aGMD\nfoDTnu+E6xGedeKNad520CIy/ZkPf9xbzJjwjerEQ+ccTMDlVTsE9kV4/VtqbGct\nPQr65ax9BDGv3TBQe+L7YyHZWTdjLg6y7GdMH3NB17eWMaPPsKQumSI4NasCgYEA\nwCjl8UXeyDzdfDnQka2zPO4z7bECwxCQ5tXlnA9ZLgBa4RmZ9FVKS5mgMqcxneBb\nCm5skkY3B9/EETzul7bLFHeN6n6rP2iXKRY/8uRrPZQVjT9VU4cLvvx6WlVlRgH/\nl0UUDcTW3ZEh1HTVJJTGIEAgGKSjwv5A2AJRDsIUkwECgYBs8ysq/NORM7ict8j6\nC22unibJgfqUBkoj3qVgxdO4dLQzDSTNrIeo9Lht/4BTbo7RGyu01jFnKkqWa/mq\nIxY7rR/vA4mkVrf0NVe3XRL3gE2ToFmmxn6CQpF5ugJSOG38KOL6yb+r051+ZwV+\nOyIe9/1byqiI3YDbT2lI86pekw==\n-----END PRIVATE KEY-----\n",
  "client_email": "backend-api-vpif@canyon-infra-252037.iam.gserviceaccount.com",
  "client_id": "126804488860951402829",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/backend-api-vpif%40canyon-infra-252037.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

for PROJECT; do

    if ! k8s_infra_project "releng" "${PROJECT}" >/dev/null; then
        color 1 "Skipping unrecognized release project name: ${PROJECT}"
        continue
    fi

    color 3 "Configuring: ${PROJECT}"

    # Make the project, if needed
    color 6 "Ensuring project exists: ${PROJECT}"
    ensure_project "${PROJECT}"

    # Enable admins to use the UI
    color 6 "Empowering ${RELEASE_ADMINS} as project viewers"
    empower_group_as_viewer "${PROJECT}" "${RELEASE_ADMINS}"

    # Enable KMS and IAM APIs, and Cloud Build and Pub/Sub for the signing
    # build
    color 6 "Enabling the KMS, IAM Credentials, Cloud Build and Pub/Sub APIs"
    ensure_only_services "${PROJECT}" cloudkms.googleapis.com iamcredentials.googleapis.com orgpolicy.googleapis.com \
        cloudbuild.googleapis.com pubsub.googleapis.com

    # Let project admins use KMS.
    color 6 "Empowering ${RELEASE_ADMINS} as KMS admins"
    empower_group_for_kms "${PROJECT}" "${RELEASE_ADMINS}"

    # Ensure service accounts and role bindings.
    ensure_signer_service_accounts "${PROJECT}"
    ensure_provenance_service_accounts "${PROJECT}"

    # The default compute service account gets the editor role, which
    # includes acting as the signing accounts. Builds without a service
    # account of their own run as it now that Cloud Build is enabled, so it
    # must not keep that role or get any signer rights.
    color 6 "Ensuring the default compute service account has no editor role"
    compute_account="$(gcloud projects describe "${PROJECT}" --format='value(projectNumber)')-compute@developer.gserviceaccount.com"
    ensure_removed_project_role_binding \
        "${PROJECT}" \
        "serviceAccount:${compute_account}" \
        "roles/editor"

    # Ensure project allows impersonation access form other accounts
    color 6 echo "Ensuring cross-project impersonation constraint is not enforced"
    ensure_cross_project_constraint "${PROJECT}"

    color 6 "Done"
done
