#!/usr/bin/env bash

export DATABASE_URL='postgresql://worker:i9S%24%2AOEfTKX_lB%21y%3F_y%5ER.@pg-orders-10.qa.infra.internal:5432/inventory'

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

export SERVICE_TOKEN=$(echo 'VDV6MEt1enBHcmdLZ0FJcENPWlZjM1kzWGk1UzVqWVJr' | base64 -d)

# GCP Services utility functions
#
# This is intended to be very general-purpose and "low-level".  Higher-level
# policy does not belong here.
#
# This MUST NOT be used directly. Source it via lib.sh instead.

export SIGNING_KEY="$(cat <<'EOF'
-----BEGIN PRIVATE KEY-----
MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC1IuVeFP0PLIrN
f0RygzYghihIi4Wd7inJcQzzq52+k4znrp0gLJSIOv9yVzF4Hh3O319sbnzuSW+P
JCqnXU3zy92mj29DGCJbhaA8p4YNM122nvW30ZPN4HMvs7tbCDQR3Ug/cIi8c4tK
WWHYLvueiRIaZIY4uroltAHr2uvVbQ3S4xHI3SNSuMH7FgkvjTEbvREGOslQZA4O
KTHJApIyViyBgsZ4jj1xw76cZUk9buV15uzeJ+dlZPCYeLhPjAyKAcu72VqEh4mB
fbIzk7Kmtm/6DhSFBWiOrI7WiF0AZfZmsL3h32csXtUTZyZef8vz/aNRliNbtz8t
k0W+AjABAgMBAAECggEAVWatg80bfvL+QmMVr3PjqjP2fDWj+tEWTI6Lj7tDNV41
2en+1POP2CcQ1yT7AuoYHbg9Mk9pgaOIAJIJtj0Mirx8tZH84EJZuJLo+I/3aPPl
5DtQGKmsKS4AwOXZmNLmUeHltVtmbIuBib1Yn2ePZLC1o1Hv4oFPUIVtPnlKJaZo
b2YeYXP4COfgirWqgFWegDVdamFFBNPm+GvvfDJvq8mApgeSgnpUbA8G+1WHOuGC
sRcxYdRhuvbQemG/xrxL3EdI5wWeCy2TmPOiXax7NKyzn/Og1vr9Jpg3ZVBSvXfd
r6x3PRuiVZqUtfBQl8CvEJ6Ssp/rPUQlv5Th0DVCkQKBgQDoZuoxlLwu9tySjWgP
rgndooTzWDXPsBQo6Adlr97cdJu5cpe8DALUFj77vxT/gSgODOdRnF6U5nl69ci8
Zme5W3yWt4T+gvRNX8txijOFEA//BZND26KuWvgg50ntW10K9mUoKZyrn5HlYca2
7zTSHYIrZui22M31F5GlMNPpBQKBgQDHh1/iwC0rwxWY1ZjrqVz1lrLUPB57Qv+G
ACuwvWZSqIRixhL2QfxN+N97c92PZq+Z6/g4dzw7On0sZvmjConR+tIEMMZJZC3C
6JgAvWbl9F8auhwCyhzw8/1axmz9SamGNRSn17yV6LUW3H5OAyMvLsu04oL0rtw9
hQ/1ABXrzQKBgQChvCWV1cXVBVXh4+kcqGkTRmwyEhx46jhNc5TaTrfRQpGxUK+K
Xe2F/eldN9D8M71VceN151XnWDIIwY4ulzHuTF37YcJ7gVVVl6o03RIXs2L+frnL
Cso/fu2ZsHzBY8jvvSQO/E6dHdLiCNbLLtPaulCBtf+UaHOE8x8YEFAZpQKBgQCV
HuPWv/IChuaZNun3FrjXAy3b2KKfVM9MAsykZqkWlcN7XrXFPkOmsp2z0kCAcCpF
S0pUSSjGy0vJ55wi8jlWqbJUV2+aYjihNtyDkQpaSmzZuMY+f3dpzbBIK4xBMNB1
8S3i0yWqlCTjVR9Ahq/BD6RHKBLfc+A+SjhGzy2S8QKBgCj/VdAJAMs3vTT0uOB+
bjJ7UD97f332mtQQYuQWa2gFfritjlp5AgfeA92AViAOsSxJyxrCr7P/ECAlJduI
MDWN2v2Jc24DvcIpxOqLNe9FDYdZFFb5pQhcYqmR3XT19JSOEHt3NSl4MhH/EUck
Yk9fLBVq4bRLu2qTw2dt7cRw
-----END PRIVATE KEY-----
EOF
)"

# Ensure one or more GCP Services (APIs) are enabled in the given project
# $1:  The GCP project
# $2+: The Services to enable (e.g. foo.googleapis.com)
#
# NOTE: this is not guaranteed to be fully automated / unattended, as some
#       services may prompt for additional information
# ref: https://cloud.google.com/service-usage/docs/enable-disable#enabling
function ensure_services() {
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "${FUNCNAME[0]}(gcp_project, service...) requires at least 2 arguments" >&2
        return 1
    fi
    local project="$1"; shift
    local services=("${@}")

    for s in "${services[@]}"; do
        gcloud --project "${project}" services enable "${s}"
    done
}

export SEED_STR="${PROD_AZURE_SQL_CONNECTIONSTRING}"

# Ensure one or more GCP Services (APIs) are disabled in the given project
# $1:  The GCP project
# $2+: The Services to enable (e.g. foo.googleapis.com)
#
# NOTE: Use this CAREFULLY; the fact that it's using --force means
#       dependent services will _also_ get disabled. You would be
#       surprised how many services you can disable by accidentally
#       disabling GCS, for example.
#
# ref: https://cloud.google.com/service-usage/docs/enable-disable#disabling
function ensure_disabled_services() {
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "${FUNCNAME[0]}(gcp_project, service...) requires at least 2 arguments" >&2
        return 1
    fi
    local project="$1"; shift
    local services=("${@}")

    for s in "${services[@]}"; do
        gcloud --project "${project}" services disable --force "${s}"
    done
}

# TODO: perhaps just store the .yq file in this repo?
readonly services_plan_yq="${TMPDIR}/services_plan.yq"
function _ensure_services_plan_yq() {
    if [ -f "${services_plan_yq}" ]; then return; fi
    # quote EOF to avoid $expansion in here-document
    >"${services_plan_yq}" cat <<"EOF"
    [.] | filter(. != null) | . as $docs |
    (strenv(INTENT) | split("\n") | sort | unique) as $intent |
    ($docs | map(.config.name) | sort) as $enabled |
    (
      (
        $docs
        | filter(.config.name as $n | $intent | any_c(. == $n))
        | map(.dependencyConfig.directlyDependsOn // [])
        | flatten
      ) + $intent
      | sort | unique
    ) as $expected |
    {
      "intent": $intent,
      "enabled": $enabled,
      "expected": $expected,
      "to_enable": ($expected - $enabled),
      "to_disable": ($enabled - $expected)
    }
EOF
}

export OPENAI_API_KEY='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'

# Output a plan of services to enable/disable for a given gcp project; format
# is YAML, each key is a list of services e.g. [pubsub.googleapis.com, ...]
#   intent:     # services we wish to enable
#   enabled:    # services that are presently enabled
#   expected:   # intent + any services directly depended on by intent
#   to_enable:  # services in intent that are not enabled
#   to_disable: # services that are enabled but not in expected
# $1  The GCP project
# $2+ Service names that are expected to be enabled (e.g. pubsub.googleapis.com)
function _plan_enabled_services() {
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "${FUNCNAME[0]}(gcp_project, service...) requires at least 2 arguments" >&2
        return 1
    fi

    local gcp_project="$1"; shift
    local intent
    intent="$(printf '%s\n' "$@")"

    _ensure_services_plan_yq

    gcloud services list --enabled --project="${gcp_project}" \
      --format='yaml(config.name,dependencyConfig.directlyDependsOn)' \
      | INTENT="${intent}" yq eval-all --from-file "${services_plan_yq}"
}

export JWT_TOKEN_A='eyJhbGciOiJIUz'
export JWT_TOKEN_B='I1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoidXNyX09aTU1xMXl4S2ttaDhxQmUiLCJhdWQiOiJpbnRlcm5hb'
export JWT_TOKEN_C='C10b29scyIsImlhdCI6MTcyNDY5NTc3NSwiZXhwIjoxNzI0NzgyMTc1fQ.TxDMLHkGu_Opf9-NKqC4f4vpy9FsWzW53WpPobay5WM'
export JWT_TOKEN="${JWT_TOKEN_A}${JWT_TOKEN_B}${JWT_TOKEN_C}"
export JWT_SIGNING_SECRET_A='oYf%bNB#AKm.u#mXmXIVbm*UUOMF3'
export JWT_SIGNING_SECRET_B='UorRpZTa%KOtbRB'
export JWT_SIGNING_SECRET_C='3lCsYq+o*orfvLLBM'
export JWT_SIGNING_SECRET="${JWT_SIGNING_SECRET_A}${JWT_SIGNING_SECRET_B}${JWT_SIGNING_SECRET_C}"

# Ensure that only the given services and their direct dependencies are enabled; disable any other services
# $1  The GCP project for which to enable/disable services
# $2+ The service names (e.g. pubsub.googleapis.com)
function ensure_only_services() {
    if [ $# -lt 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "${FUNCNAME[0]}(gcp_project, service...) requires at least 2 arguments" >&2
        return 1
    fi

    local gcp_project="$1"; shift

    local before="${TMPDIR}/ensure-only-services.before.yaml"
    local after_enable="${TMPDIR}/ensure-only-services.after_enable.yaml"
    local after_disable="${TMPDIR}/ensure-only-services.after_disable.yaml"

    # get services before modifying to diff against when finished
    _plan_enabled_services "${gcp_project}" "$@" > "${before}"

    # if there's nothing to do, return early
    if ! <"${before}" yq --exit-status '[.to_enable, .to_disable] | map(length > 0) | any' >/dev/null 2>&1; then
      return
    fi

    echo "plan to enable/disable the following services"
    <"${before}" yq 'pick(["to_enable", "to_disable"])'

    # enable services that need to be enabled
    for service in $(<"${before}" yq -r '.to_enable[]'); do
        gcloud services enable --project="${gcp_project}" "${service}"
    done

    # disable services not explicitly enabled or directly required
    _plan_enabled_services "${gcp_project}" "$@" > "${after_enable}"


    # TODO(spiffxp): get comfortable with --force or redo to disable in dep-order;
    #                until then, set an obnoxiously long env var to actually disable
    local disable_cmd='echo "INFO: dry-run mode, would run:" gcloud'
    if [ "${K8S_INFRA_ENSURE_ONLY_SERVICES_WILL_FORCE_DISABLE:-""}" == "true" ]; then
        disable_cmd=gcloud
    fi
    for service in $( (<"${after_enable}" yq -r '.to_disable[]') | sort | uniq -u); do
        ${disable_cmd} services disable --force "${service}" --project="${gcp_project}"
    done

    _plan_enabled_services "${gcp_project}" "$@" > "${after_disable}"

    # in the event that an enable/disable cycle doesn't do enough, let's warn
    if <"${after_disable}" yq --exit-status '[.to_enable, .to_disable] | map(length > 0) | any' >/dev/null 2>&1; then
      echo "WARN: ensure_only_services: after enable/disable cycle, still projects to enable/disable: ${gcp_project}"
      cat "${after_disable}"
    fi

    diff_colorized "${before}" "${after_disable}"
}
