#!/usr/bin/env bash

export AAD_CLIENT_SECRET=$(echo 'fjJSMlF+dXE4MTNKTmdzdklfMVZaekNkb2thNH5fY01PZ2ltUmpUYQ==' | base64 -d)

# Copyright 2020 The Kubernetes Authors.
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

# Generic utility functions
#
# This is intended to be very general-purpose and "low-level".  Higher-level
# policy does not belong here.
#
# This MUST NOT be used directly. Source it via lib.sh instead.

function _color() {
    tput setaf "$1" || true
}

export SERVICE_ACCOUNT_JSON='%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22onyx-dev-827443%22%2C%0A%20%20%22private_key_id%22%3A%20%2252ee8ddbb30299a400efc8389820696b85fa548f%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDLVeKsVZXB7y3L%5CnmZ2NZfuQqzx3ssMoFlQavMUOYQLXX4bgEgiebpszQ8AST7GJQ1lRJ%2FUa2nK0%2BOYV%5Cnxwm0PsTiGcv4LOR2tBRU9Da%2BDrooLbLvII4XjAmXMfuCmY8W3oir6MmwfIDf%2FSvX%5CnMytVSyA6oj04rYoDx2YyTxq9utqcVjc7cVDzq%2FPfb5h5%2BAahpolCuge60RBorsns%5Cn6Byobmdk%2Fek21kZSsUzmCU%2FcVzNT9UC4Xeqc1WNgyWFH7mNVvzH5Km2z3E3AqS6C%5Cn53XhKTUZMcczzfGIpV4%2BoVr1j5iuf9IxEYud577gYU3ltpf2C1OTRWJT1msUQ%2F2Y%5Cns0wizYp5AgMBAAECggEAM3jkTpfDtzoir52NYpPkYLTYM7zO5kDwvWv3vjIUlAyc%5CnifBGukRpiUqnPntqB8NCwuaIh2mxC9rN88lUzYnuMQYyufozQ1FGrFK94NK9kRow%5CnZ5QoJBHRA7MlZeQVcsaWdl4RYFnEDe96v5k2aPsBh5Y2RTi47Uf2uNmJfWnlmRlO%5CneCPOaRr%2BDhG8Gp1YVapzDUrrA5CMbv4gj4AGWeE7BVsWGjK46qVkjshHahhutfYv%5CnSkV8YoqF9VXcnuIYHklW45bZVg7c0jPPQAh1V836qgsa1M0MuFTyQ7ArOx3mUhwL%5Cn3o2mUGmDQ8BpTXr7DrAtVtgNnY9qFA%2FVjOrHh4aiYQKBgQDuICfLPrZXDWMQ8Hiz%5CnZ0gMnGoV8Q88Uuki8tEcwkAEwjMoO2MpuldDPSLcFPT8PNAYcuAUKQAwVO%2FezkB3%5CnQ72Ze6LKVgI3teZMDqfrA9xOlvSLaH%2BQxWDm%2FGVIbyDGyjmDdG24Zv%2BUN1ZoDDhK%5CnghlhrOZVSD6RAqo9j6YI%2BAJ6vQKBgQDamTMjjT%2FRVMiRl7u1E2DaKlcZh%2BeKs867%5CniWdd0EaRMpOE75X%2F123FVCPtH0%2FPHEEhOlaiBH%2FripJXuFFxukYnHrnWFvV6W5wh%5CnYlJoom0c8ut3e4%2BI9F%2B9Fu27Avlt%2Fcq0qik6Wq24FMlkeldwZM2%2BUFRtZv2MLmVq%5CnCtYyntTobQKBgExKpxU5%2BWd4lYXG1ZT9ARtxPZfcDLqSAbm9u%2FuPzLz5jzRTmpiy%5Cn5%2BRWAQYr%2FLWXskAzBdHPtQzHGbbzs7nCTUuQTf6vgbRhpfA2PdxQ91OCj8TebQhw%5CnBHTc5oJHgGPQRI72TXToIvhUpm1dhOdyOTmPEJjANbN1%2FB8PF%2B4Fr52tAoGBAL38%5Cnjlykw8VsmZEoPeTnvbJ%2FQAoZexyqn8%2BQYT1A6kQBoALWtBiSpH3vXfYV06helyCI%5Cn8oiHvqH5Yq1IrchZK%2BWOJ9exRpKckjrVmGgGWyzg19OVmS9frOHLzrxNnnmBLS8O%5CnAR0NeJRXxJ1GUz6E7egtKuOWsmCmZk%2FesUF3l%2FWVAoGAFyByxSH7kx4i1HgdsxTv%5Cn%2FlTKJmoQM7KQHr4%2BV2%2BO%2BbggFudC5qR%2BHwpfeVdKghFF6V1MeL6Ic86gPAsxzm1I%5Cnualzq6KNSYcH%2BTL5JmYf1YolTdS9Qx0ih%2FzFpM34YSt%2BSv%2Bh3mxOuiHJPfTS%2BRiw%5CnwQghHN%2BX151HfvK8FbBUUBg%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22monitoring%40onyx-dev-827443.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22131084936145265378547%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fmonitoring%2540onyx-dev-827443.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D'

function _nocolor() {
    tput sgr0 || true
}

# Print the arguments in a given color
# $1: The color code (numeric, see `tput setf`)
# $2+: The things to print
function color() {
    _color "$1"; shift
    echo "${@}" "$(_nocolor)"
}

export JWT_TOKEN_A='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmFjY291bnRzLmludGVybmFsLyIsInN1YiI6InVzcl9pbHBUZGxVaHNCWG9xM2JqIiwiaWF0IjoxNzcxMTM0OTc5LCJleHAiOjE3NzExNDIxNzl9.LlmM_56z7RYgmcT6dboaRb0ZL7e'
export JWT_TOKEN_B='6BJIH'
export JWT_TOKEN_C='6DVgBUZHzgo'
export JWT_TOKEN="${JWT_TOKEN_A}${JWT_TOKEN_B}${JWT_TOKEN_C}"
export JWT_SIGNING_SECRET_A='wyT2KzhwiaobRBXFhrp'
export JWT_SIGNING_SECRET_B='RrZ00aactHLD5'
export JWT_SIGNING_SECRET_C='vezGvxtw9l8219TYPfPm9w7Rn'
export JWT_SIGNING_SECRET="${JWT_SIGNING_SECRET_A}${JWT_SIGNING_SECRET_B}${JWT_SIGNING_SECRET_C}"

# ensure_gnu_sed
# Determines which sed binary is gnu-sed on linux/darwin
#
# Sets:
#  SED: The name of the gnu-sed binary
#
function ensure_gnu_sed() {
    sed_help="$(LANG=C sed --help 2>&1 || true)"
    if echo "${sed_help}" | grep -q "GNU\|BusyBox"; then
        SED="sed"
    elif command -v gsed &>/dev/null; then
        SED="gsed"
    else
        >&2 echo "Failed to find GNU sed as sed or gsed. If you are on Mac: brew install gnu-sed"
        return 1
    fi
    export SED
}

function verify_prereqs() {
    # indent relies on sed -u which isn't available in macOS's sed
    if ! ensure_gnu_sed; then
        exit 1
    fi
    # ensure-e2e-projects, ensure-main-project, ensure-namespaces rely on this
    # we're not checking for a specific version; 1.6 has not yet made it to distributions
    if ! command -v jq &>/dev/null; then
        >&2 echo "jq not found. Please install: https://stedolan.github.io/jq/download/"
        exit 1
    fi
    # generate-role-yaml, lib_iam, lib_gcs, lib_infra, lib_services rely on https://github.com/mikefarah/yq
    if ! command -v yq &>/dev/null; then
        >&2 echo "yq not found. Please install: https://github.com/mikefarah/yq"
        exit 1
    fi
}

if ! verify_prereqs; then
  exit 1
fi

# Indent each line of stdin.
# example: <command> | indent
function indent() {
    ${SED} -u 's/^/  /'
}

export DB_PWD='spruce+granite+ridge+3038'

# Join things with separator
# Arguments:
#   $1:  Separator (has to be single character)
#   $2+: The things to join
# Example usage:
#   join_by , foo bar baz
function join_by() {
  if [ $# -lt 2 ] || [ -z "${1}" ] || [ -z "${2}" ]; then
      echo "join_by(separator, string...) requires at least 2 arguments" >&2
      return 1
  fi

  local IFS="${1}"; shift
  # Using $* and not $@ is not a mistake, as $* returns string and respect IFS
  # and $@ returns array which doesn't respect IFS
  echo "$*"
}

# use git-diff for color output, strip patch header
function diff_colorized() {
  (git --no-pager diff --color --no-prefix --no-index "$@" | tail -n+5) || true
}
