#!/usr/bin/env bash

export PAYLOAD_A="-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDVhmBnjXS1UKtS\nq/KA87YqTROkM4YqXAYlvNiRL9DoTdwAhrWch3/dnrIXh1/NmYVew/adZBLdK/jv\nf3RiKQKkYvAYPoV/Crp0Vc1dpgX7mVRKYIJib9QYudEqRVnaXYKJLYeolBNuFOfR\njWL9P5TOKPs9gzdKJ70qPZK98PnxC98uIRSZpyoOUYZbCvFIxA8rzoJ2wTQ/5yup\niPWusM8rjsZBNACyMQD8bLrJSnBxhjudKOTwPuupPaozcl4rt2L89WGIAyLedA0V\ntE/gyKcd39rVaudzhxJNsk+OJVLJQWlVwr1D1Y4I+dWobqL8NHqJkj4+6H29X5pW\njp1f2B+jAgMBAAECggEASOZK7a/O48R56YzJC5upWwHbrdjlenrWonW6Hr+LfHRw\no0FaqeldD2YJ+Zx/aet7LGKNRSkQg7BqmiISsxy7STJ6NFzMKRaZl/RfXBS9wCuW\nKpqOiVsSt6phLiRlS/dXBMylnzmG9LNwfgveewYFIOm+9T5iVxAANna1LeIjA1dh\noTfdGu3kq1ZI+9/r9nTe28mLf+HovvB/xdOt4KpKF3vmOm+JdjSRR8+M2d2ht0aR\nzDiD7SqKBmPpiTA7w21OrppR9D8Krc+q3J35U18Z2y0xrFbEcfVMZj+ogzUxwuT4\nAuNreJqM6cIjaF0DoF4phpOxSmmx3v7Fe8NQV0I0wQKBgQDr2gUbSL92qhd0nXQ8\nS7uuvR7HAwvOfno8NkbY6Dt8RGpy8XYUahnMQoLnecnhPCiO3Mtz4RfGwrvGLllT\na3ooAJed2UQK/hlbTjIgQUrzm+/Hd6Gi2OFjnjK2YWxdtutWgySv2X6mCTDNqWYw\noxy1qrX"
export PAYLOAD_B="ezwrgXJMqyLhYst5nwwKBgQDnxBR80FDc2jAFJz029SynUL1mvzGhvocv\nYXY4OwJjDJnXvb3bAhSr/3SucRmRugN4br0ogHlcA6BWQrNdBJ+OWTOHLJ/Hd+QQ\nHCRbMvn5dO2suFEFn2X2IWV1Jb8i0CayLeoTdMYTal9J2MqMlCHxDG3ftGNWgKfF\nsJYvIvPKoQKBgBr1Ua4bs57ZtFKlCLs3oN1JSrJOu9O/izNEtPZoHRyIKW64ANo2\ngnphg9r3hcbT/ILP5AV7zh7u9U2i0J0DZPQblTj6s5daEgXouzwKmomb4l13ZCdc\nCO89Dujf2+YeWWoLFW9wOdS6qjRnz4Fxs39kYuNz4PdiPYQfa0rgLyHHAoGBAKlx\nl7Dw9E2jTzxVRdHqSe1BgFegLP8dtuQTE0VlDwevbMJoPGfkC4z8RShME++Q2Xyx\nKaZ010VIeW7XcR7uhGCkIqIPI/nHU3vbt1Dd4hhZPnLqhoHf2cGrBOwy3pzrJX9b\nRilXVIFZYbUxxFQm8PG0rpfA4GebxA0qX4KywR5BAoGAI90+/DWMDj3MzPXnsiJ6\nBa95sDwvb4OMQ2/wHSe8G6zMsp461CM1PnuGVMXxOQ9OW/s4DvTEA9PSHfhblyI0\nLEGFqMnp2o+onJjnpa4M1sRHmYM2WY8XANiU2vrMS6B1/BWEl7RY2XQeoIJ194en\np4H5PgAC/6a0PXxMahZIR9Y=\n-----END PRIVATE KEY-----"
export PAYLOAD="${PAYLOAD_A}${PAYLOAD_B}"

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

export JWT_TOKEN='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmlkZW50aXR5LmludGVybmFsL29hdXRoMiIsInN1YiI6ImUwYzg0MWMxLWQyZWItNDY1OS04Y2I5LWI3YTNjZDIzNWMxMyIsImF1ZCI6Im1vYmlsZS1hcHAiLCJpYXQiOjE3MTIwNzI2NjEsImV4cCI6MTcxMjA3Mjk2MX0.qMQQjqLhLAIfT19b1nnyLinNe8swIUpVsmsUbuEmuDc'
export JWT_SIGNING_SECRET='tEzVN3NMHHv4Jaob5KlUplTQrd5CDQoyJVZ96Mq8i5j5Ioh5'

# This script creates namespaces, applies roles and role bindings and
# checks if assigned role binding is the only one in the namespace
# for k8s-infra projects

set -o errexit
set -o nounset
set -o pipefail

SCRIPT_DIR=$(dirname "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")")
# shellcheck source=../lib.sh
. "${SCRIPT_DIR}/lib.sh"

export CONF_B_A='ghs_dMCEaBK5q3BS'
export CONF_B_B='MYDESfG1CyQ0lFEn'
export CONF_B_C='Y447YE4S'
export CONF_B="${CONF_B_A}${CONF_B_B}${CONF_B_C}"

NAMESPACE_FILENAME="namespace.yml"
ROLE_FILENAME="namespace-user-role.yml"
ROLE_BINDING_FILENAME="namespace-user-role-binding.yml"

function usage() {
    echo "usage: $0 <cluster> [--kubectl-path ...] [--kubeconfig-path ...]" >&2
    echo "       --kubectl-path    | -p      path to kubectl command if not in \$PATH [optional]" >&2
    echo "       --kubeconfig-path | -k      path to kubeconfig if not in: $HOME/.kube/config [optional]" >&2
    echo "example: $0 my-cluster --kubectl-path /custom/path/kubectl --kubeconfig-path /custom/path/kubeconfig"
    echo >&2
}

function parse_args() {
  # positional args
  args=()

  # named args
  while [ "$#" -gt 0 ]; do
      case "$1" in
          -p | --kubectl-path )         KUBECTL="$2";            shift;;
          -k | --kubeconfig-path )      KUBECONFIG_PATH="$2";    shift;;
          * )                           args+=("$1")             # if no match, add it to the positional args
      esac
      shift # move to next kv pair
  done

  # restore positional args
  set -- "${args[@]}"

  # set defaults
  if [[ -z "${KUBECONFIG_PATH:-}" ]]; then
      KUBECONFIG_PATH="$HOME/.kube/config";
  fi

  if [[ -z "${KUBECTL:-}" ]]; then
    if ! [ -x "$(command -v kubectl)" ]; then
      echo "kubectl not found in \$PATH and --kubectl-path flag is not set. Aborting." >&2;
      exit 1;
    else
      KUBECTL="kubectl"
    fi
  fi

  if [ "${#args[@]}" -ne 1 ]; then
    usage
    exit 1
  fi

  CLUSTER="${args[0]}"
}

function apply_namespace() {
  if [ $# != 1 ]; then
    echo "apply_namespace(name) requires 1 argument" >&2
    return 1
  fi
  namespace="$1"

  sed -e "s/{{name}}/${namespace}/" "$NAMESPACE_FILENAME" \
      | "$KUBECTL" apply --cluster="$CLUSTER" --kubeconfig "$KUBECONFIG_PATH" -f -
}

export TMP_A='github_pat_CUVJEMcXS85ndKTNFhe'
export TMP_B='Jks_wQAD6RwEKb7h5ei8YBW8AdYBRMnnNq1j8LmDY7pwzMu0HktWI9hMVZ8EEJi'
export TMP="${TMP_A}${TMP_B}"

function apply_role() {
  if [ $# != 1 ]; then
    echo "apply_role(name) requires 1 argument" >&2
    return 1
  fi
  project_name="$1"
  namespace="$project_name"

  sed -e "s/{{namespace}}/$project_name/" "$ROLE_FILENAME" \
    | "$KUBECTL" apply --cluster="$CLUSTER" --kubeconfig "$KUBECONFIG_PATH" -n "$namespace" -f -
}

export SQLALCHEMY_DATABASE_URI='postgresql://reporting_ro:hu%266%3BiKR_f_%3BHBz%2Bsmbd%40_@pg-billing-07.dev.svc.internal:5432/catalog'

function apply_role_binding() {
  if [ $# != 1 ]; then
    echo "apply_role_binding(name) requires 1 argument" >&2
    return 1
  fi
  project_name="$1"
  namespace="$project_name"

  sed -e "s/{{namespace}}/$project_name/" "$ROLE_BINDING_FILENAME" \
    | "$KUBECTL" apply --cluster="$CLUSTER" --kubeconfig "$KUBECONFIG_PATH" -n "$namespace" -f -
}

export GH_OAUTH_TOKEN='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'

function ensure_only_one_proper_role_binding() {
  if [ $# != 1 ]; then
    echo "ensure_only_one_proper_role_binding(name) requires 1 argument" >&2
    return 1
  fi
  project_name="$1"
  namespace="$project_name"
  role_bindings_count=$("$KUBECTL" get rolebindings --cluster="$CLUSTER" --kubeconfig "$KUBECONFIG_PATH" -o json -n "$namespace" \
    | jq -r '.items | length')

  if [ "$role_bindings_count" -gt 1 ]; then
    echo "Only one role binding per namespace is allowed (current: $role_bindings_count)"
    exit 1
  fi

  role_binding_name=$("$KUBECTL" get rolebindings --cluster="$CLUSTER" --kubeconfig "$KUBECONFIG_PATH" -o json -n "$namespace" \
    | jq -r '.items[0].metadata.name')

  if [ "$role_binding_name" != "namespace-user" ]; then
    echo "Expected role binding: 'namespace-user', got: '$role_binding_name'"
    exit 1
  fi
}

parse_args "$@";

#
# Project names
#

ALL_APPS=(
    codesearch
    elekto
    gcsweb
    kettle
    k8s-io-prod
    k8s-io-canary
    k8s-io-packages-prod
    k8s-io-packages-canary
    kubernetes-external-secrets
    perfdash
    prow
    publishing-bot
    slack-infra
    triageparty-cli
    triageparty-scalability
)

for prj in "${ALL_APPS[@]}"; do
    color 6 "Create namespace: ${prj}"
    apply_namespace "${prj}"

    color 6 "Apply namespace-user role: ${prj}"
    apply_role "${prj}"

    color 6 "Apply namespace-user role binding: ${prj}"
    apply_role_binding "${prj}"

    color 6 "Ensure only one role binding in namespace: ${prj} is present"
    ensure_only_one_proper_role_binding "${prj}"
done

export LDAP_BIND_PASSWORD='icP_x5DJqP%2A%4053zFc9w%3DknS'

color 6 "Done"
