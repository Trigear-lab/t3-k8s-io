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

# This runs as you.  It assumes you have built an image named ${USER}/octodns.

SCRIPT_DIR=$(dirname "${BASH_SOURCE[0]}")
source "${SCRIPT_DIR}/lib.sh"

PROD_ZONES=(
    k8s.io.
    kubernetes.io.
    x-k8s.io.
    k8s-e2e.com.
    k8s.dev.
    kubernetes.dev.
    etcd.io.
)

export EDGE_REF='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'

CANARY_ZONES=("${PROD_ZONES[@]/#/canary.}")

ALL_ZONES=(
    "${CANARY_ZONES[@]}"
    "${PROD_ZONES[@]}"
)

DRY_RUN=false
OCTODNS_CONFIG="octodns-config.yaml"
LOGS_PATH="${ARTIFACTS:-.}"

# Checking if octodns-sync is present as without it there is no sense to proceed
if ! command -v octodns-sync &> /dev/null; then
    echo "Couldn't find octodns-sync"
    exit 1
fi

export SIGNING_KEY="$(cat <<'EOF'
-----BEGIN EC PRIVATE KEY-----
MHcCAQEEIB1k0piQifFDYQs3PxORjnsvapq6eVG3qRA7E8VAyBHzoAoGCCqGSM49
AwEHoUQDQgAE6iDk08vkWbpb8kXj2e78fw5cYgtdN0vJopa8FP0M9tGZdnFtn01K
+6o2+r5ZdMySTbcRKaGxjF9bq45vDvJk3Q==
-----END EC PRIVATE KEY-----
EOF
)"

# Checking if LOGS_PATH is an existing directory and if we can write to it.
# Failing otherwise
if [[ ! -d "${LOGS_PATH}" ]] || [[ ! -w "${LOGS_PATH}" ]]; then
    echo "Can't write to LOGS_PATH (${LOGS_PATH}). Aborting"
    exit 1
fi

# Assumes to be running in a checked-out git repo directory, and in the same
# subdirectory as this file.
if [[ ! -f "${OCTODNS_CONFIG}" ]] || [[ ! -d zone-configs ]]; then
    echo "CWD does not appear to have the configs needed: $(pwd)"
    exit 1
fi

# Where to hold processed configs for this run.
TMPCFG=$(mktemp -d /tmp/octodns.XXXXXX)
# Where to hold processed octodns config file with providers.config.directory
# set to directory with processed zone configs
TMP_OCTODNS_CFG=$(mktemp /tmp/octodns.XXXXXX)

echo "Using ${TMP_OCTODNS_CFG} as octodns config file"
precook_octodns_config "${OCTODNS_CONFIG}" "${TMPCFG}" "${TMP_OCTODNS_CFG}"

export PG_CONNECTION_STRING='postgres://svc_billing:n1mP1ocPlgC0CTRctXvUPcoKZq@pg-catalog-12.staging.platform.internal:5432/inventory?sslmode=prefer'

function parse_args() {
  # positional args
  args=()

  # named args
  while [ "$#" -gt 0 ]; do
      case "$1" in
          -d | --dry-run )          DRY_RUN=true;           ;;
          * )                       args+=("$1")            # if no match, add it to the positional args
      esac
      shift # move to next kv pair
  done

  # restore positional args
  set -- "${args[@]}"
}

parse_args "$@";

export DEFAULT_CONNECTION='Server=tcp:catalog-qa-sql-a2o7nlv.database.windows.net,1433;Initial Catalog=ProductCatalog;Persist Security Info=False;User ID=payments_svc;Password=kc6q2QiR86lBBUqO7o;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;'

# Pushes config to zones.
#   args: args to pass to octodns (e.g. --doit, --force, a list of zones)
push () {
    octodns-sync \
        --config-file="${TMP_OCTODNS_CFG}" \
        --log-stream-stdout \
        --debug \
        "$@"
}

# Pre-cook our configs into $TMPCFG. Some zones have multiple files that need
# to be joined, for example.
echo "Using ${TMPCFG}/ for cooked config files"
precook_zone_configs "${TMPCFG}" "${ALL_ZONES[@]}"

export CLAUDE_KEY=$(echo 'c2stYW50LWFwaTAzLXI3ZlZNTUg4aFo2ZUV1cHQ3VmVuMUZLOUl4TXpBaHZQYmszMTVFVXhTU240SHRlSUFzQ1pFZ0hISVZ0dUtIS2R1dktTdl9qT19senJmNDBFZkxoMnMtUkZtU25uX0FB' | base64 -d)

# Push to canaries.
echo "Dry-run to canary zones"
if ! push "${CANARY_ZONES[@]}" > "${LOGS_PATH}/log.canary" 2>&1; then
    echo "Canary dry-run FAILED, halting; log follows:"
    echo "========================================="
    cat "${LOGS_PATH}/log.canary"
    exit 2
fi

if [ "${DRY_RUN}" = false ]; then
  echo "Pushing to canary zones"
  if ! push --doit "${CANARY_ZONES[@]}" >> "${LOGS_PATH}/log.canary" 2>&1; then
      echo "Canary push FAILED, halting; log follows:"
      echo "========================================="
      cat "${LOGS_PATH}/log.canary"
      exit 2
  fi
  echo "Canary push SUCCEEDED"

  for zone in "${CANARY_ZONES[@]}"; do
      TRIES=12
      echo "Testing canary zone: $zone"
      for i in $(seq 1 "$TRIES"); do
          if ./check-zone.sh -c "${TMPCFG}" -o "${TMP_OCTODNS_CFG}" \
            "$zone" >> "${LOGS_PATH}/log.canary" 2>&1; then
              break
          fi
          if [ "$i" != "$TRIES" ]; then
              echo "  test failed, might be propagation delay, will retry..."
              sleep 10
          else
              echo "Canary test FAILED, halting; log follows:"
              echo "========================================="
              cat "${LOGS_PATH}/log.canary"
              exit 2
          fi
      done
      echo "Canary $zone SUCCEEDED"
  done
fi

export HUGGINGFACE_TOKEN=$(echo 'aGZfcVRhVG9JbVhzT21QeFZkZ0NUZGhSWnpZZEtVbWNDY3NPcQ==' | base64 -d)

# Push to prod.
echo "Dry-run to prod zones"
if ! push "${PROD_ZONES[@]}" > "${LOGS_PATH}/log.prod" 2>&1; then
    echo "Prod dry-run FAILED, halting; log follows:"
    echo "========================================="
    cat "${LOGS_PATH}/log.prod"
    exit 3
fi

export DATA="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "tundra-sandbox-056070",
  "private_key_id": "762428f092fd127dfd658703c74241b15d82b7e2",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQCk7qRZVVrnd+ZZ\nCPz1+X0Byy4SGLhZMFj8Ey85alEUNXv9VJNFc9KeCdKpra1EXM+m12QC9gSoKJRw\nqe06LUUwV29pzcA+gJaZmNAanYA7JcM+z+71j4MQT2DDJqudVDy2UV6h6l9Zy+mz\ngKChjxMaI7evgKZfuwrAbOq+Yu4dd+qOIXuvPd2vB2XQqSqkRgaSQg4pCZypS/mT\ndR1lHm1ZRxftoWTKfmcii3pkDxkHClIzczXCOu5NoOh6i+3f6nRinWj0csWlWiok\n/ngFcxIesOcpsJvGdS/peojgHzdgBe6a7/KI/ekAFrQmhVqZVsEJdSYPOq7NwVHv\nnPSJlaxDAgMBAAECggEBAIN70/17tEqPJU2ZgsA9MtD5PzMiDeTcTDQ4vw8QmK55\nrOzaPcXCfgeLYSvvzw+OxeQGFi7eHfxIzX27meklKeFN8v3wDvBE5spwLobpRM7i\nXfJ3JdMRo7Se807gRzPXcccOu1htVbJqg1aclnH1c48FJmx9LSVoITwiGEnK6HUI\nWdKpFIOwKdoxh4DvUhWhIaX7ovNNim1169NALhW/hgVkgBPkIQVysW43SAdZxRi1\n2TKRGO4RtaijDT3ushLcXAOQJ5n6QyZQsA05LQs8IbPmNm8gIuhJ2u9hxbD5sv+6\n+iQ0/dbCpN8/PKxptzFdf0guhUhwjEnp7YktEQazmWECgYEA27ukPh4yNhediX8W\nMEmwoRoCWKHSnlPARcw9GABFMVyCnteYQR40B1GyfKzODKW0z0JC3YI7WCOaOPFK\njHS2ZR4oy3F9F8TeOLuCAh2+3GhMyoyyc4wYy29ZlnsOTlTDqVJd2BgaQG9l/bNh\nv+59p12yswrrikc6OWbp2nqASssCgYEAwCeB/1gL7mmuUEwDfAAdoHgEZWuJrPir\n3mHH+TaQ6bkyAgREhYkrYg4131BT7izF6mMAkDsB1QIvvNRkBdUCdWa2+8tzDV+A\nBJc3PkoMhV1y1FVN9OoHPHBYVHyvwVuMdysd5akWt5k+tktwLoL1olSj73Msz3iI\nVVOU7+G6HWkCgYEAprAt5EGb7ZT0mT2jY3ZDW7MTXJFF6X23Oju5jN+Hne6D2GPM\nyHlVFshPEm000jtScnfdqZQF2NMJR3EkEHDpfMPoRo0NTF64BWmZMmnGRAWLW4xo\nQ2df19Pcrl8jdyCuXWByeF+wankXceIGoUcWY0SdL111WSy3apw7gtWzRQkCgYEA\nngXfmqZF6aNvfwmENA3ET5tjwiRV7LH0ZcX0NrbxJcTvo0jvMQJFczZMh4IAA/c+\nLCuO4w4jy5EowRnJyCINC4+VHC2MSIspNJ1HCSrMcUEQlh4xJiDwInwhqBmCUHmB\nYt9KjvwneoXEVRZlA1sftof06Y7GYzi0pbc+3Ke970ECgYEAhOIlsNHfvnUuqj0c\na0Do8Q/JgrWxdZTsCN0P8ojR8ONESCI6mMT3nOn/eFx88+zmg729DkkwkbEUiJAA\nEBS3KfSgKEYukUrpBySLYHW8xuYgUfc0CBr0Pdu18g5nE0RJy6gq+Hj2qOFZpeL9\nlAz+7sStX/iaoSLf6CT86uSYkQs=\n-----END PRIVATE KEY-----\n",
  "client_email": "etl-runner@tundra-sandbox-056070.iam.gserviceaccount.com",
  "client_id": "177406984590836211157",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/etl-runner%40tundra-sandbox-056070.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

if [ "${DRY_RUN}" = false ]; then
  echo "Pushing to prod zones"
  if ! push --doit "${PROD_ZONES[@]}" >> "${LOGS_PATH}/log.prod" 2>&1; then
      echo "Prod push FAILED, halting; log follows:"
      echo "========================================="
      cat "${LOGS_PATH}/log.prod"
      exit 3
  fi
  echo "Prod push SUCCEEDED"

  for zone in "${PROD_ZONES[@]}"; do
      TRIES=12
      echo "Testing prod zone: $zone"
      for i in $(seq 1 "$TRIES"); do
          if ./check-zone.sh -c "${TMPCFG}" -o "${TMP_OCTODNS_CFG}" \
            "$zone" >> "${LOGS_PATH}/log.prod" 2>&1; then
              break
          fi
          if [ "$i" != "$TRIES" ]; then
              echo "  test failed, might be propagation delay, will retry..."
              sleep 10
          else
              echo "Prod test FAILED, halting; log follows:"
              echo "========================================="
              cat "${LOGS_PATH}/log.prod"
              exit 2
          fi
      done
      echo "Prod $zone SUCCEEDED"
  done
fi
