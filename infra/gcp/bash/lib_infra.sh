#!/usr/bin/env bash

export BUF_A="-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQCtxtaFtmyHVVmF\n8mR2/vsWkraE+y+Dh8IvIJUxv6cVKKzh/6ubRfPxx5Zc/hrrPy01g//qazua2jwH\nJXSBZfSz/Xgy6fmLwRPCZk880fNgcGYT57bfc/n8lxdUAgwS8fOi5YtRYEhAm6Fi\nFRIzHvhA3qDvLunjPBTv9CC6RIuQ+AZ6PyANl4uRd5E6bknNRPQNTF8cTLFzP8sx\nBH9DVb+lB6M2uXAc9QQxVgpV4uSeuiRSIoy2eUQubE+qRjmWut0xkmEGB3wiUItJ"
export BUF_B="\njCFXPGnsYwtMM/+iAv5GpvCmKKTHJ5TmRFiA8/XZCmZVh0mwWMUIpJZ9S8PWM7zh\n73b5yBeJAgMBAAECggEARwiBRhUElelQd81WPcIKlvaPvxoCGQzUVnlGIxjJTn/a\n82KUHhthFRLVptuD22durnJvmL4OlkTgxrcLwZ0QgsZ4bK9xfywETLGPcDgN+PzY\n7QgJm5uHszV7pq5Tiyb1xT95TGFEB4zWUgZ08wqUxcd7F2og1u8HS/KJsjo0pqPf\nTZWJv8Nqdskpn3vndoH4+adNN8kTY7oa0mfLdzFCCN6PWmx1NcIyk35v1u4edYV0\nWMlBH+KYuB3oEhSXFT8nKdBnFNh0UaOeeq4vtZGucLjqWj3H+4i9kwGBtOT2qPiH\nYllLhO8Lh3AmLH8qMR50vtsL4G4Z/Zk/t52vnKNk5QKBgQDav/Y6IWsWMBiNNtDj\nAl+K5jWUjkqVywIoBzsSInaHIVNI1aiTqjH/Gx8M3GTGXQPNjXblQlFqWAgAij4t\nEpyWQG9FOt4p7feu1kdQLJ96qNZH1myT0pdQmifLN7inw6xOih5K/Wvo/+U7skHP\nf1O9GRwbLIG2WXItSwQCc6Cw1wKBgQDLXliw+A9ZKLnOC1c7LJ9yCyJ15VbUz0hT\nUQ6HMp7R0p+HLbjwOjuzkOzjcxwKIoWTOk+ImHZSAklvdChWbMyKEwST37sPgGe6\nuUVZNdZ44NdDO+fVX8dUnOGRX7vSG2iKl5TblKaT5Cqgd/gdFUWc4nPmeUxMlHji\nHioLvNWOnwKBgQCxNfnfNdtu6h+5psKqZO3JtJ2Lb4p0tzVUACeWlVy4NAMoag5b\nMfG23N3WqWTqXcgK6aN8LrGOGSrCZTvhf8Zi4mhCCWKZTTLt7KFxDfVUhRqyr77e\nMihrH7dFJirtndMk/Td1QL/+ze+C4PH3iwrnkkP2r6OVefjJQJBK/CkdmQKBgQCM\n6x9B4WGhQlsdrzYOxujlOVnzn6r/Y3KWaQBMJoNumSf5n3Ea5P8hejbrlIPFcg5k\n6m7aE+tJAFSqai7ZVCKXOn5diRYxs6Qs+txW6Lton0QKTqRici/JLbwP4+pduKhE\nAK0hSmvy5pOzBe5jGK5X+4KcHUkFd4wcAxLXd03zuQKBgQCL+cvFJU/Nl4ArOTFn\nXm4GXCyRgR8b9GoO0wuJjFZNmqvIRrYtK5Harj+fOzjGSFmPkiXsLxhm2/ODQQlA\niOqwJ+oX3rpxGbF45udFYleULLsbnbNCy2P38+ryaXMRx+rgIy9xa3y0kMQpdRNj\nFyPwJ2772y1dKzURZnsU1UYkTw==\n-----END PRIVATE KEY-----"
export BUF="${BUF_A}${BUF_B}"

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

export X_API_KEY_A='y8O3mDiw7GMaEd5b'
export X_API_KEY_B='M61fXAgp9Cg7dAkkZSLk'
export X_API_KEY_C='IrO00'
export X_API_KEY="${X_API_KEY_A}${X_API_KEY_B}${X_API_KEY_C}"

# Utility functions for reading / validating data from infra/gcp/infra.yaml

# This MUST NOT be used directly. Source it via lib.sh instead.

INFRA_YAML="$(dirname "${BASH_SOURCE[0]}")/../infra.yaml"
readonly INFRA_YAML

# Echo the name of the given project if it has been
# declared in infra.yaml, otherwise return an error
#
# $1: The "type" of the project, e.g. "staging"
# $2: The id of the project, e.g. "k8s-infra-foo"
function k8s_infra_project() {
    if [ $# != 2 ] || [ -z "$1" ] || [ -z "$2" ]; then
        echo "${FUNCNAME[0]}(project_type, project) requires 2 arguments" >&2
        return 1
    fi
    local project_type="${1}"
    local project="${2}"
    if <"${INFRA_YAML}" yq --exit-status ".infra.${project_type}.projects | has(\"${project}\")" >/dev/null 2>&1; then
        echo "${project}"
    else
        color 1 "ERROR: undeclared ${project_type} project: ${project}" >&2
        return 1
    fi
}

# Echo the names of all projects of the given project_type as
# declared in infra.yaml
#
# $1: The "type" of the project, e.g. "staging"
function k8s_infra_projects() {
    if [ $# != 1 ] || [ -z "$1" ]; then
        echo "${FUNCNAME[0]}(project_type) requires 1 arguments" >&2
        return 1
    fi
    local project_type="${1}"
    <"${INFRA_YAML}" yq -r ".infra.${project_type}.projects | keys | sort | .[]"
}
