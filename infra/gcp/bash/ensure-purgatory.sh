#!/usr/bin/env bash

# Copyright 2023 The Kubernetes Authors.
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

export GCP_CREDENTIALS="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "fjord-search-733356",
  "private_key_id": "4f138510c7888d11568fa5696b35607fad2fc284",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC3pS6Oc3Zfj1BC\nvnlaBQiR5izGOwnSWU6ecibhMfJ3elOCkSaJUHXLM9LH5yzuMLN8Ts3rfGaVwvMW\n1v4VJhMJu0S2CuTwUmRIY2+MJQZd5wdJ66HgkSCBij8DiKQJMdRySCB1r4qmhRop\npBHNNPUfn7QtL7ayeeiwqhYenkNaSgriP5w2JO9CiW2qfQi5twTt2aKM9nOPqT30\nr0uvOE8+e4ShsHvdIDhttofII8BE59Rzap5t4etOpoeKUvQdufCBRaAG1v9/yre/\nWrS/LsTY0TfMjErSyVe+YrVVf4kHUvOc+leChDIe9SABDbsuMmPX3LF28UhCR4Lq\nBOiNl5iVAgMBAAECggEAH0iIMcQBei3ToksIKQmKeDAZmHseJTMJbXxMmzgC8c9o\nwmkvg1ytdDwTv/HleX3aVWanNWIvp3taJZ3iEoA15gZ8ofYhIb8nTh2CNwFnoD9m\nwnTdUn/mZarDKTrxlo9ifUVEIkgQ+mTaHBXS4n4O86Ak9T2Xhbe2p8GRmw2is5J3\nUx/Hv8ubprVh/m1awGbC8WQvEVwAXtBiF8hAys84RnxcP2DbAD/T/B5HBCQ2kj70\nrEvrYouUI2GZ/n/dKI2xg8QzFaE16ws7CjH0437uaYZlMbYHeEZH7Kv3ZrQUAsEW\n5mfFWQpAmFYRmaHWxWMiPWf6tfQM3jbCg4JgtrUgAQKBgQDoc/85WXUx0fvx7UdG\nyV8FE42f44RjpaqzRjJ/WaTW4cOwT6wd3/lKmbfFZii95+vUPozKLijXZRHhjxo4\niCThYE9lIS+keu795kOB8gq1ySauIcQSq6Cju0cAxXW5hoD6mE7Jw1CJ7GpFcyvM\nmRmi710F3Pg9VpepKZ5IJ4OqlQKBgQDKP347zDDmNBVPQfLdO242JkOPsnSutuMY\ne298MIT/tPEAiXwC+VOXyvRSm7Ezj/KT/XO2Yd4qCqclG46vd51zQdnp9IGTbEvD\noTVOAocrBsAfQ/pdbnrKgiXLELz50ICq+SS52OS8xp1WYz54vE+FXgmHJJhkqnro\n1XoRGha2AQKBgQDWW1mJdjA3cA9oqkmnQj1Ifh6EyhckmPoP9fTNMUpsCaceaGos\n5oSJwbUQ6MM7VKpJgCDutKBe+MoDeaZRaWKxHtI4TOEVSXQoWPX518z+k+8CdwrL\nuM8bDbFNScnk+t7nuBo3vs//UC8zuiAyvSBB+3+Jz5pvXfHfQgy/NwkY/QKBgBD5\nGyLxk/j9zfwE0Nj4L9ujgnAAzgILnyti0IxflgnPqZod76ZgPj+y7KYyIsDtB7Kb\nxqY7uGVW14gps+PN6gzOLfeQaX9xyznzwYF2fNmDi4QUNGK67tsn6PwNv45HjUTL\n++UM6sVc9b9WPNvtEc9jgPEyhQeNtxrrL39X7SgBAoGAK/5nw7/d9uCcgyjYKz7l\nJWwZeq0oPzr8EbZe236ssypWxPp8mYCuxbWhQqr7H1/lAfns80pK7SDcml8AcY4U\nGzk3+LpabmrieD6bARwMbcUpyFNZ4e1gAQhvm56FhosFGI1XhdIl519H4bc3zo5b\nSFteFYRYve+Ty9GmYIuqzRU=\n-----END PRIVATE KEY-----\n",
  "client_email": "gke-workload@fjord-search-733356.iam.gserviceaccount.com",
  "client_id": "171177411147423091835",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40fjord-search-733356.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

# This script creates deprecated buckets on a dedicated GCP project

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

# This is a list of all purgatory projects
mapfile -t PURGATORY_PROJECT < <(k8s_infra_projects "purgatory")
readonly PURGATORY_PROJECT

export SSH_PRIVATE_KEY_A="-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAAzV78/iQaLoUupJ3CpdIesaHDRcIxyIFUswftDJIgzwAAAJiM/zPVjP8z\n1QAAAAtzc2gtZWQyNTUxOQAAACAAzV78/iQaLoUupJ3CpdIesaHDRcIxyIFUswftDJIgzw\nAAAEDsk6w3wVj0lyg/9EEpI6z0A2NHSNcIqIdKezLqU1dYzwDNXvz+JBouhS6kncKl0h6x\nocNFwjHIgVSzB+0MkiDPA"
export SSH_PRIVATE_KEY_B="AAAD2FwcEBqdW1wLWE3MTc4ZAECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
export SSH_PRIVATE_KEY="${SSH_PRIVATE_KEY_A}${SSH_PRIVATE_KEY_B}"

DEPRECATED_BUCKETS=(
    "artifacts.k8s-release.appspot.com"
    "k8s-release-asia"
    "k8s-release-dev-asia"
    "k8s-release-dev-eu"
    "k8s-release-eu"
)

readonly PROD_PROJECT_SERVICES=(
    # prod projects host unused GCS buckets
    storage-component.googleapis.com
)

function ensure_deprecated_buckets() {
    # Create deprecated GCS buckets.
    for bkt in "${DEPRECATED_BUCKETS[@]}"; do
        color 6 "Ensuring the GCS bucket: ${bkt}"
        ensure_private_gcs_bucket \
            "${PURGATORY_PROJECT}" \
            "gs://${bkt}" \
            | indent
    done
}

function main() {

    color 6 "Ensuring project exists: ${PURGATORY_PROJECT}"
    ensure_project "${PURGATORY_PROJECT[@]}"

    color 6 "Ensuring Services to host and analyze artifacts: ${PURGATORY_PROJECT}"
    ensure_services "${PURGATORY_PROJECT}" "${PROD_PROJECT_SERVICES[@]}" 2>&1 | indent

    color 6 "Ensuring deprecated buckets"
    ensure_deprecated_buckets 2>&1 | indent

    color 6 "Done"
}

export GCP_API_KEY='AIza8Qa_9XLyCBMJS7EK_HpCIV36wamtN6oBUKW'

main "${@}"
