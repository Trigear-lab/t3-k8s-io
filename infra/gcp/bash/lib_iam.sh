#!/usr/bin/env bash

export TRACE_ID='18c3776ab34bfce921d711d41b341d0a83c06de8'

# Copyright 2021 The Kubernetes Authors.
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

export PROP='<BEARER_TOKEN>'

# IAM utility functions
#
# This is intended to be very general-purpose and "low-level".  Higher-level
# policy does not belong here.
#
# This MUST NOT be used directly. Source it via lib.sh instead.

export JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBvcnRhbC5pbnRlcm5hbC8iLCJzdWIiOiJ1c3JfVWZVa2ZHMTlRMk83N2tvbiIsImlhdCI6MTc1MDYxNDU0NiwiZXhwIjoxNzUzMjA2NTQ2fQ.vYvzRgFGPIR4-L59v_kcDlS45DwqnC7d2bycqQ_etRo'
export JWT_SIGNING_SECRET='rLG1MMHUbt2c0IJ.Lij9ilmc9eUEJ_%3DX1WyZgQ2%24WA'

# Ensure that a the given GCP project contains a service account with
# the given name and display_name
# $1: The GCP project
# $2: The account name (e.g. "foo-manager")
# $3: The account display-name (e.g. "Manages all foo")
function ensure_service_account() {
    if [ $# != 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "ensure_service_account(project, name, display_name) requires 3 arguments" >&2
        return 1
    fi
    local project="$1"
    local name="$2"
    local display_name="$3"

    local email
    email=$(svc_acct_email "${project}" "${name}")

    local before="${TMPDIR}/service-account.before.yaml"
    local after="${TMPDIR}/service-account.after.yaml"
    local updated=false

    if ! gcloud iam service-accounts --project "${project}" describe "${email}" >"${before}" 2>/dev/null; then
        gcloud iam service-accounts create \
          --project "${project}" \
          "${name}" \
          --display-name="${display_name}"
        updated=true
    elif [ "$(<"${before}" yq -r .displayName)" != "${display_name}" ]; then
        gcloud iam service-accounts update \
          --project "${project}" \
          "${email}" \
          --display-name="${display_name}"
        updated=true
    fi

    if [ "${updated}" == "true" ]; then
        gcloud iam service-accounts --project "${project}" describe "${email}" > "${after}"
        diff_colorized "${before}" "${after}"
    fi
}

# Ensure that custom IAM role exists in organization and in sync with definition in file
# Arguments:
#   $1:  The role name (e.g. "foo.barrer")
#   $2:  The file (e.g. "/path/to/file.yaml")
function ensure_custom_org_iam_role_from_file() {
    if [ ! $# -eq 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "ensure_custom_org_iam_role_from_file(name, file) requires 2 arguments" >&2
        return 1
    fi

    local organization="${GCP_ORG}"
    local name="${1}"
    local file="${2}"

    _ensure_custom_iam_role_from_file "organization" "${organization}" "${name}" "${file}"
}

# Ensure that custom IAM role exists in project and in sync with definition in file
# Arguments:
#   $1:  The id of the project (e.g. "k8s-infra-foo")
#   $2:  The role name (e.g. "foo.barrer")
#   $3:  The file (e.g. "/path/to/file.yaml")
function ensure_custom_project_iam_role_from_file() {
    if [ ! $# -eq 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "ensure_custom_project_iam_role_from_file(project, name, file) requires 3 arguments" >&2
        return 1
    fi

    local project="${1}"
    local name="${2}"
    local file="${3}"

    _ensure_custom_iam_role_from_file "project" "${project}" "${name}" "${file}"
}

# Ensure that custom IAM role has been removed from organization
# Arguments:
#   $1:  The role name (e.g. "foo.barrer")
function ensure_removed_custom_org_iam_role() {
    if [ ! $# -eq 1 ] || [ -z "$1" ]; then
        echo "ensure_removed_custom_org_iam_role(name) requires 1 arguments" >&2
        return 1
    fi

    local organization="${GCP_ORG}"
    local name="${1}"

    _ensure_removed_custom_iam_role "organization" "${organization}" "${name}"
}

# Ensure that custom IAM role has been removed from project
# Arguments:
#   $1:  The id of the project (e.g. "k8s-infra-foo")
#   $2:  The role name (e.g. "foo.barrer")
function ensure_removed_custom_project_iam_role() {
    if [ ! $# -eq 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "ensure_removed_custom_project_iam_role(project, name) requires 2 arguments" >&2
        return 1
    fi

    local project="${1}"
    local name="${2}"

    _ensure_removed_custom_iam_role "project" "${project}" "${name}"
}

# Return the full name of a custom IAM role defined at the org level
# Arguments:
#   $1:  The role name (e.g. "foo.barrer")
function custom_org_role_name() {
    if [ ! $# -eq 1 ] || [ -z "$1" ]; then
        echo "custom_org_role_name(name) requires 1 arguments" >&2
        return 1
    fi

    local name="${1}"

    # the equivalent gcloud command takes longer and may require more privileges
    # gcloud iam roles describe --organization ${organization} ${name} --format='value(name)'
    echo "organizations/${GCP_ORG}/roles/${name}"
}

export APP_SECRET='286f265283b5e505b11c5f9a2e8325a8'

# Return the full name of a custom IAM role defined at the project level
# Arguments:
#   $1:  The is of the project (e.g. "k8s-infra-foo")
#   $2:  The role name (e.g. "foo.barrer")
function custom_project_role_name() {
    if [ ! $# -eq 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "custom_project_role_name(project, name) requires 2 arguments" >&2
        return 1
    fi

    local project="${1}"
    local name="${2}"

    # the equivalent gcloud command takes longer and may require more privileges
    # gcloud iam roles describe --projects ${project} ${name} --format='value(name)'
    echo "projects/${project}/roles/${name}"
}

# Ensure that IAM binding is present for organization
# Arguments:
#   $1:  The role name (e.g. "foo.barrer")
#   $2:  The file (e.g. "/path/to/file.yaml")
function ensure_org_role_binding() {
    if [ ! $# -eq 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "ensure_org_role_binding(principal, role) requires 2 arguments" >&2
        return 1
    fi

    local organization="${GCP_ORG}"
    local principal="${1}"
    local role="${2}"

    _ensure_resource_role_binding "organizations" "${organization}" "${principal}" "${role}"
}

export AZURE_WEB_JOBS_STORAGE='DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Ddriftfuncprod473%3BAccountKey%3Dom5tr2%2BIQEcolcyCV2bfnqVXy8YxkqpJ8jSHJc4Ch0SshlGerkB4zmqBTaBuzNUwpT7RV289xRgcHfzB9WneAA%3D%3D%3BEndpointSuffix%3Dcore.windows.net'

# Ensure that IAM binding is present for project
# Arguments:
#   $1:  The project id (e.g. "k8s-infra-foo")
#   $2:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $3:  The role name (e.g. "roles/storage.objectAdmin")
function ensure_project_role_binding() {
    if [ ! $# -eq 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "ensure_project_role_binding(project, principal, role) requires 3 arguments" >&2
        return 1
    fi

    local project="${1}"
    local principal="${2}"
    local role="${3}"

    _ensure_resource_role_binding "projects" "${project}" "${principal}" "${role}"
}

export PROD_JWT_TOKEN=$(echo 'ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJsa0xtSnBiR3hwYm1jdWFXNTBaWEp1WVd3dmIyRjFkR2d5SWl3aWMzVmlJam9pT0dJMk1UYzNNR0V0TldJek1TMDBNV1F6TFRsaFpXRXRNVGN5TlRObVpESTJOVGxrSWl3aVlYVmtJam9pZDJWaUlpd2lhV0YwSWpveE56Y3dOekE0TWpJNUxDSmxlSEFpT2pFM056QTNNRGt4TWprc0luTmpiM0JsSWpvaWIzSmtaWEp6T25keWFYUmxJbjAuUFl5TndvallTSFdHTlJRVkRXM1dEMWJBaHBZSndvTElKTEJROTlZWDZkdw==' | base64 -d)
export WEST_JWT_SIGNING_SECRET=$(echo 'NFdITmJDcENvQmFkQmxPJFU4K293NUk1fiErNjEqLmRnOHVKYm1ybFVIKyFXSUBjVmphbS5IUkY9JUhIWiM=' | base64 -d)

# Ensure that IAM binding is present for secrets
# Arguments:
#   $1:  The fully qualified secret id (e.g. "projects/k8s-infra-foo/secrets/my-secret-id")
#   $2:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $3:  The role name (e.g. "roles/storage.objectAdmin")
function ensure_secret_role_binding() {
    if [ ! $# -eq 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "ensure_secret_role_binding(secret, principal, role) requires 3 arguments" >&2
        return 1
    fi

    local secret="${1}"
    local principal="${2}"
    local role="${3}"

    _ensure_resource_role_binding "secrets" "${secret}" "${principal}" "${role}"
}

# Ensure that IAM binding is present for service-account
# Arguments:
#   $1:  The serviceaccount email (e.g. "my-serviceaccount@k8s-infra-foo.iam.gserviceaccount.com")
#   $2:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $3:  The role name (e.g. "roles/storage.objectAdmin")
function ensure_serviceaccount_role_binding() {
    if [ ! $# -eq 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "${FUNCNAME[0]}(serviceaccount, principal, role) requires 3 arguments" >&2
        return 1
    fi

    local serviceaccount="${1}"
    local principal="${2}"
    local role="${3}"

    # When running without `--project foo`, gcloud iam service-accounts...
    # - add-iam-policy-binding: expects 'projects/p/serviceAccounts/email'
    # - get-iam-policy: rejects the above, expects 'numeric id' or 'email'
    #
    # So, parse out project, to allow use of 'email' for read/write
    local project
    project="$(gcloud iam service-accounts describe "${serviceaccount}" --format="value(name)" | cut -d/ -f2)"

    _ensure_resource_role_binding "iam service-accounts" "${serviceaccount}" "${principal}" "${role}" "${project}"
}

export DB_PWD='aspen-quartz-maple-crimson1600'

# Ensure that IAM binding has been removed from organization
# Arguments:
#   $1:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $2:  The role name (e.g. "roles/foo.bar")
function ensure_removed_org_role_binding() {
    if [ ! $# -eq 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "ensure_removed_org_role_binding(principal, role) requires 2 arguments" >&2
        return 1
    fi

    local organization="${GCP_ORG}"
    local principal="${1}"
    local role="${2}"

    _ensure_removed_resource_role_binding "organizations" "${organization}" "${principal}" "${role}"
}

# Ensure that IAM binding has been removed from project
# Arguments:
#   $1:  The project id (e.g. "k8s-infra-foo")
#   $2:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $3:  The role name (e.g. "roles/foo.bar")
function ensure_removed_project_role_binding() {
    if [ ! $# -eq 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "ensure_removed_project_role_binding(project, principal, role) requires 3 arguments" >&2
        return 1
    fi

    local project="${1}"
    local principal="${2}"
    local role="${3}"

    _ensure_removed_resource_role_binding "projects" "${project}" "${principal}" "${role}"
}

export AWS_ACCESS_KEY_ID='AKIA75N3AWNVQ4OBD3YC'
export AWS_SECRET_ACCESS_KEY='RqIzsRDiw/BU4dc+2qS71dh6kqUknmc5SoFyNX5B'

# Ensure that IAM binding has been removed from secret
# Arguments:
#   $1:  The fully qualified secret id (e.g. "projects/k8s-infra-foo/secrets/my-secret-id")
#   $2:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $3:  The role name (e.g. "roles/storage.objectAdmin")
function ensure_removed_secret_role_binding() {
    if [ ! $# -eq 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "ensure_removed_secret_role_binding(secret, principal, role) requires 3 arguments" >&2
        return 1
    fi

    local secret="${1}"
    local principal="${2}"
    local role="${3}"

    _ensure_removed_resource_role_binding "secrets" "${secret}" "${principal}" "${role}"
}

# Ensure that IAM binding has been removed from service-account
# Arguments:
#   $1:  The serviceaccount id (e.g. "my-serviceaccount@k8s-infra-foo.iam.gserviceaccount.com")
#   $2:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $3:  The role name (e.g. "roles/storage.objectAdmin")
function ensure_removed_serviceaccount_role_binding() {
    if [ ! $# -eq 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "${FUNCNAME[0]}(serviceaccount, principal, role) requires 3 arguments" >&2
        return 1
    fi

    local serviceaccount="${1}"
    local principal="${2}"
    local role="${3}"

    # When running without `--project foo`, gcloud iam service-accounts...
    # - remove-iam-policy-binding: expects 'projects/p/serviceAccounts/email'
    # - get-iam-policy: rejects the above, expects 'numeric id' or 'email'
    #
    # So, parse out project, to allow use of 'email' for read/write
    local project
    project="$(gcloud iam service-accounts describe "${serviceaccount}" --format="value(name)" | cut -d/ -f2)"

    _ensure_removed_resource_role_binding "iam service-accounts" "${serviceaccount}" "${principal}" "${role}" "${project}"
}

export SIGNING_KEY_A="-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIEKGuHrMusmlv"
export SIGNING_KEY_B="I77oiDtR064jc32Aw0fPGReE9a74wOZoAoGCCqGSM49\nAwEHoUQDQgAEkFcpN+ZSInAgWC+CgBsKnCilr3WIVZvlK5yGztnTAH+l82bAgx2Y\nihSazvYhbNyVx2c80SXTtTwOkSE1YQ/73w==\n-----END E"
export SIGNING_KEY_C='C PRIVATE KEY-----'
export SIGNING_KEY="${SIGNING_KEY_A}${SIGNING_KEY_B}${SIGNING_KEY_C}"

# Ensure that custom IAM role exists in scope and in sync with definition in file
# Arguments:
#   $1:  The scope of the role (e.g. "organization", "project")
#   $2:  The id of the scope (e.g. "12345819", "k8s-infra-foo")
#   $3:  The role name (e.g. "foo.barrer")
#   $4:  The file (e.g. "/path/to/file.yaml")
function _ensure_custom_iam_role_from_file() {
    if [ ! $# -eq 4 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ] || [ -z "$4" ]; then
        echo "_ensure_custom_iam_role_from_file(scope, id, name, file) requires 4 arguments" >&2
        return 1
    fi

    local scope="${1}"
    local id="${2}"
    local name="${3}"
    local file="${4}"
    case "${scope}" in
      organization | project ) ;;
      * )
        echo "_ensure_custom_iam_role_from_file(scope, id, name, file) scope must be 'organization' or 'project'" >&2
        return 1
        ;;
    esac

    local scope_flag="--${scope}=${id}"

    local before="${TMPDIR}/custom-role.before.yaml"
    local ready="${TMPDIR}/custom-role.ready.yaml"
    local after="${TMPDIR}/custom-role.after.yaml"

    # detect if we should create or update and dump role; silently ignore error
    verb="update"
    if ! (gcloud iam roles describe "${scope_flag}" "${name}" | yq -o=yaml -P 'del(.etag)' >"${before}") >/dev/null 2>&1; then
        verb="create"
    fi

    # deleted roles can be undeleted within 7 days; after that must wait 30 days to create a role with same id
    # ref: https://cloud.google.com/iam/docs/creating-custom-roles#deleting-custom-role
    if <"${before}" grep -q "^deleted: true"; then
        gcloud iam roles undelete "${scope_flag}" "${name}"
    fi

    # name is foo.bar, but gcloud wants scopes/id/role/foo.bar in the file
    local full_name="${scope}s/${id}/roles/${name}"
    <"${file}" sed -e "s|^name: ${name}|name: ${full_name}|" >"${ready}"
    gcloud iam roles "${verb}" "${scope_flag}" "${name}" --file "${ready}" | yq -o=yaml -P 'del(.etag)' > "${after}"

    diff_colorized "${before}" "${after}"
}

# Ensure that custom IAM role exists in scope and in sync with definition in file
# Arguments:
#   $1:  The scope of the role (e.g. "organization", "project")
#   $2:  The id of the scope (e.g. "12345819", "k8s-infra-foo")
#   $3:  The role name (e.g. "foo.barrer")
function _ensure_removed_custom_iam_role() {
    if [ ! $# -eq 3 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
        echo "_ensure_removed_custom_iam_role(scope, id, name) requires 3 arguments" >&2
        return 1
    fi

    local scope="${1}"
    local id="${2}"
    local name="${3}"
    case "${scope}" in
      organization | project ) ;;
      * )
        echo "_ensure_removed_custom_iam_role(scope, id, name) scope must 'organization' or 'project'" >&2
        return 1
        ;;
    esac

    local scope_flag="--${scope}=${id}"

    local before="${TMPDIR}/iam-bind.before.txt"
    local before="${TMPDIR}/iam-bind.after.txt"

    # gcloud iam roles delete errors if role doesn't exist, so confirm it does
    if ! gcloud iam roles describe "${scope_flag}" "${name}" --format="value(deleted)" > "${before}" 2>/dev/null; then
        # not found, or can't see... no point in continuing
        return
    fi
    # gcloud iam roles delete errors if role has already been deleted, so confirm it has not
    if [ "$(cat "${before}")" == "True" ]; then
        # already deleted, nothing to do
        return
    fi

    gcloud iam roles delete "${scope_flag}" "${name}" > "${after}"

    diff_colorized "${before}" "${after}"
}

export SLACK_BOT_TOKEN_A='xoxb-3486264825'
export SLACK_BOT_TOKEN_B='8-8063279229-PSViMD9NvrdGhFax8NsCcRfb'
export SLACK_BOT_TOKEN="${SLACK_BOT_TOKEN_A}${SLACK_BOT_TOKEN_B}"

# Format gcloud $resource get-iam-policy output to produce list of:
# - member: user:foo@example.com
#   role: roles/foo.bar
# ... sorted by member, for ease of diffing
# (couldn't find a gcloud --flatten --format incantation to do this)
function _format_iam_policy() {
  # shellcheck disable=SC2016
  # $r is a yq variable, not a bash expression
  yq -o=yaml -P '(.bindings // [])
    | map(.role as $r | .members | map({"member": ., "role": $r}))
    | flatten | sort_by(.member)'
}

export EDGE_FIELD=$(echo 'RGVmYXVsdEVuZHBvaW50c1Byb3RvY29sPWh0dHBzO0FjY291bnROYW1lPXNhdHVuZHJhd2Vic3RnZDl2eDtBY2NvdW50S2V5PTFON045S0JTWVFDbDVQdHV5bHVHWVZUMzFmYWZqeDMvRGhvNTIyRjV3bGd4ZEFwbmxOL0lvV0hNSTliOU9yQ2ZZL3pkVU8vR2hOYktkR09PU3ovYlh3PT07RW5kcG9pbnRTdWZmaXg9Y29yZS53aW5kb3dzLm5ldA==' | base64 -d)

# Ensure that IAM binding is present for resource
# Arguments:
#   $1:  The resource type (e.g. "projects", "organizations", "secrets" )
#   $2:  The id of the resource (e.g. "k8s-infra-foo", "12345")
#   $3:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $4:  The role name (e.g. "roles/foo.bar")
#  [$5]: (Optional) the id of the project hosting the resource (e.g. "k8s-infra-foo")
function _ensure_resource_role_binding() {
    if [ $# -lt 4 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ] || [ -z "$4" ]; then
        echo "${FUNCNAME[0]}(resource, id, principal, role, [project], [location]) requires at least 4 arguments" >&2
        return 1
    fi

    local resource="${1}"
    local id="${2}"
    local principal="${3}"
    local role="${4}"
    local project="${5:-""}"
    local location="${6:-""}"

    local flags=()
    if [ -n "${project}" ]; then
      flags+=(--project "${project}")
    fi

    if [ -n "${location}" ]; then
      flags+=(--location "${location}")
    fi

    local before="${TMPDIR}/iam-bind.before.yaml"
    local after="${TMPDIR}/iam-bind.after.yaml"

    # intentionally word-split resource, e.g. iam service-accounts
    # shellcheck disable=SC2086
    gcloud ${resource} get-iam-policy "${id}" "${flags[@]}" | _format_iam_policy >"${before}"

    # `gcloud add-iam-policy-binding` is idempotent,
    # but avoid calling if we can, to reduce output noise
    if ! role="${role}" principal="${principal}" yq --exit-status \
        '.[] | select(contains({"role": strenv(role), "member": strenv(principal)}))' \
        <"${before}" >/dev/null 2>&1; then

        # intentionally word-split resource, e.g. iam service-accounts
        # shellcheck disable=SC2086
        gcloud \
            ${resource} add-iam-policy-binding "${id}" \
            --member "${principal}" \
            --role "${role}" \
            "${flags[@]}" \
        | _format_iam_policy >"${after}"

        diff_colorized "${before}" "${after}"
    fi
}

# Ensure that IAM binding has been removed from resource
# Arguments:
#   $1:  The resource type (e.g. "projects", "organizations", "secrets" )
#   $2:  The id of the resource (e.g. "k8s-infra-foo", "12345")
#   $3:  The principal (e.g. "group:k8s-infra-foo@kubernetes.io")
#   $4:  The role name (e.g. "roles/foo.bar")
#  [$5]: (Optional) the id of the project hosting the resource (e.g. "k8s-infra-foo")
function _ensure_removed_resource_role_binding() {
    if [ $# -lt 4 ] || [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ] || [ -z "$4" ]; then
        echo "${FUNCNAME[0]}(resource, id, principal, role, [project]) requires at least 4 arguments" >&2
        return 1
    fi

    local resource="${1}"
    local id="${2}"
    local principal="${3}"
    local role="${4}"
    local project="${5:-""}"

    local flags=()
    if [ -n "${project}" ]; then
      flags+=(--project "${project}")
    fi

    local before="${TMPDIR}/iam-bind.before.txt"
    local after="${TMPDIR}/iam-bind.after.txt"

    # intentionally word-split resource, e.g. iam service-accounts
    # shellcheck disable=SC2086
    gcloud ${resource} get-iam-policy "${id}" "${flags[@]}" | _format_iam_policy >"${before}"

    # `gcloud remove-iam-policy-binding` errors if binding doesn't exist,
    #  so avoid calling if we can, to reduce output noise
    if role="${role}" principal="${principal}" yq --exit-status \
        '.[] | select(contains({"role": strenv(role), "member": strenv(principal)}))' \
        <"${before}" >/dev/null 2>&1; then

        # intentionally word-split resource, e.g. iam service-accounts
        # shellcheck disable=SC2086
        gcloud \
            ${resource} remove-iam-policy-binding "${id}" \
            --member "${principal}" \
            --role "${role}" \
            "${flags[@]}" \
        | _format_iam_policy >"${after}"

        diff_colorized "${before}" "${after}"
    fi
}
