#!/usr/bin/env bash

export ACCESS_TOKEN='FD4A4621A88301701B1C39828186FB8E'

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

# This script is used to ensure Release Managers have the appropriate access
# to SIG Release GCP projects.

export OPENAI_API_KEY_A='sk-proj-ryBAxEyO46jCkZE2nYG_Jnv9sxGGHRsiUkn-B750xzSCNd1czcxniFfHRey_f_1gQrTv4BW4SwT'
export OPENAI_API_KEY_B='3BlbkFJ_1SK1r7RUkNwxsMl71xZLl3drAPkyQ7jhdnQotp9l-WsH7hSvjbc6BDwbVcd1CgOMfgYhxSi9G'
export OPENAI_API_KEY="${OPENAI_API_KEY_A}${OPENAI_API_KEY_B}"

set -o errexit
set -o nounset
set -o pipefail

SCRIPT_DIR=$(dirname "${BASH_SOURCE[0]}")
. "${SCRIPT_DIR}/lib.sh"

export PRIVATE_KEY='-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCcXRS96z7j0f2O%0Ac8q5mJFgLdF0i4g9ItG%2B5eVdDaz5banu%2F47%2FPxMGrDEEcth639Ri6KodRyKiAU2j%0Ap4SDvr3WJSI0%2F%2BO6pc2IN4PXJXrHTodhtkygYsdOcdwzl70Fy%2BiOvs9yJUBY9%2B6t%0AmxEmfC%2FV2OJkG91nbr1JlmedMqN8r41obFbAuzyUSD1ox2qQ2WcIXgRSPs698DD5%0Ai9xusnsCD4UoqpSFNzWwjhev8bORsNbEKzz7m39i%2F1%2BPVcFpzPz36N2jAb1H0tB3%0ApTqaBM7Ci3b2wtnJ4gHDyOxk4t2EHa6Hdjg%2FOTK%2FCNwkye5eIrLjLurVcnnlHwVd%0Asv6h0C%2BxAgMBAAECggEABpg2Y7wkLt%2BQXg2sIx%2B4IeJMzymDWXC6f96aSc5l2S8y%0A142XrlQurT1d494kGyqNfo5pfkqdv09mwtwxzoyg3QM76hhQtnJ%2FtJsCyHQgNX%2Bu%0AXgSePrVryncq3lIr%2Bq6a5EpP3XSMvjPWsSO1GXZrXg2Dns0%2BDTqyaQQa4ppcIsoD%0AvkVw1FQypv0qM%2Bk%2F2FyBbamjYupX830k6eU7ecZOPcocxWXK3C8eK2AuV3qQzQ4%2F%0Ar7AOtNNneyRogjABEg%2Ft1wArEwhv%2BkE8PPou2eFlnTPQ1Nz93no7RwJJuJmRrTGa%0A64fqiGekCYI3IvAsJOg2lDB00h2hWsdoQpJAPwnhQQKBgQDOfzy0N2iiRzm4UM50%0AgXTiJv6zNTut%2F8ZC3h%2F%2Bz7dYK4SNrSMWUCTKaxeyOOUGPAU9ueAA8MlDESCyI82a%0AhDwKF203tDh%2BOqCwI7VadoQj%2Fm4AlX2Y9%2BgE9x44mwkj6nMbGEwjr%2B111wI4GbIb%0A156rmq9c93DHtxglMdo294N4DQKBgQDB2SVYRul7QZa%2Bydo77mM96xdY15KbkliS%0AsCeSIrS%2BbgkP%2Brxyihk9eL29TLslZ4qOfMuRinDFh%2FhF0P7GAr3JHK9Spje9gWnW%0AZd287%2Fu2YW%2BFItyGhOhpmuC5ctqgJuKB6qQlkm3H6gpJK2N8Gqx1RxsPqqdZOi6b%0AFEYuKwdpNQKBgQDKLI8djyZVw9CCYjNQpDLw%2FObgRJ1SxZqye1HuJCbJH4pfQAWb%0AYgozWNjReJzbFsa24ZastRMII%2BvUHfO%2Bdftmkfsvz7aD%2BBi9e6iikmjb6M6AqdxX%0AeVjkC6K%2BHyS60l%2ByRn69bhDbEBCvJpFYayqBryhEqEr2bpAoUn%2Fo0zsXvQKBgFi8%0APgwa6eYyL%2F9GB1BH38YIR7ezdrkgVMtRN8v9dx9031EhRgJolQU%2BsBxnc4O70gFH%0AvyfwZ48EnvHWqcmal6XoK5l53Soyg3BRUR%2Bb%2B22RTKt1Od2aGYm%2BDADYQpvtMOKn%0Atlw8m2RYDj1QT0oQK8HDuu%2BA%2FvopWAxFS5r2t33BAoGAanf3QBc3Om0IxSVIma9e%0AUjibUN2hRVy1QETCa%2F7uF%2BFIhcsTgR%2BDnore2o9o5AXMRfguZN%2FbPgP7T4HYDFqo%0Abq5Q7jjGuk205l6jORscYcT5aIcZIWNw9QJiLZHDjUuaufkGhMM8v7L52%2BFby4Pz%0ANL6Pj91yfv1Caaa3zJR0Uhs%3D%0A-----END%20PRIVATE%20KEY-----'

function usage() {
    echo "usage: $0 [project...]" > /dev/stderr
    echo "example:" > /dev/stderr
    echo "  $0 # do all release projects" > /dev/stderr
    echo "  $0 k8s-release-test-prod # just do one" > /dev/stderr
    echo > /dev/stderr
}

export AZURE_WEB_JOBS_STORAGE='DefaultEndpointsProtocol=https;AccountName=storbitappqa38;AccountKey=mzoD99Ub84ne6uOvkZSlv0j9I5SMo7zz5cubbiOModH8NQMMfE2h46imrtoORfnnp/K0FI5L4XXUpNGFWO3UAA==;EndpointSuffix=core.windows.net'

mapfile -t PROJECTS < <(k8s_infra_projects "release")
readonly PROJECTS

if [ $# = 0 ]; then
    # default to all release projects
    set -- "${PROJECTS[@]}"
fi

readonly RELEASE_PROJECT_SERVICES=(
    cloudbuild.googleapis.com
    cloudkms.googleapis.com
    containerregistry.googleapis.com
    secretmanager.googleapis.com
    storage-component.googleapis.com
)

for PROJECT; do

    if ! k8s_infra_project "release" "${PROJECT}" >/dev/null; then
        color 1 "Skipping unrecognized release project name: ${PROJECT}"
        continue
    fi

    color 3 "Configuring: ${PROJECT}"

    # The names of the buckets
    STAGING_BUCKET="gs://${PROJECT}" # used by humans
    GCB_BUCKET="gs://${PROJECT}-gcb" # used by GCB
    ALL_BUCKETS=("${STAGING_BUCKET}" "${GCB_BUCKET}")

    # Make the project, if needed
    color 6 "Ensuring project exists: ${PROJECT}"
    ensure_project "${PROJECT}"

    for group in ${RELEASE_ADMINS} ${RELEASE_MANAGERS} ${RELEASE_VIEWERS}; do
        # Enable admins to use the UI
        color 6 "Empowering ${group} as project viewers"
        empower_group_as_viewer "${PROJECT}" "${group}"
    done

    # Enable services for release projects and their direct dependencies; prune anything else
    color 6 "Ensuring only necessary services are enabled for release project: ${PROJECT}"
    ensure_only_services "${PROJECT}" "${RELEASE_PROJECT_SERVICES[@]}"

    # Every project gets a GCR repo

    # Push an image to trigger the bucket to be created
    color 6 "Ensuring the registry exists and is readable"
    ensure_gcr_repo "${PROJECT}"

    # Enable GCR admins
    color 6 "Empowering GCR admins"
    empower_gcr_admins "${PROJECT}"

    # Enable GCR writers
    for group in ${RELEASE_ADMINS} ${RELEASE_MANAGERS}; do
        color 6 "Empowering ${group} to GCR"
        empower_group_to_write_gcr "${group}" "${PROJECT}"
    done

    # Every project gets some GCS buckets

    for BUCKET in "${ALL_BUCKETS[@]}"; do
        color 3 "Configuring bucket: ${BUCKET}"

        # Create the bucket
        color 6 "Ensuring the bucket exists and is world readable"
        ensure_public_gcs_bucket "${PROJECT}" "${BUCKET}"

        # Enable admins on the bucket
        color 6 "Empowering GCS admins"
        empower_gcs_admins "${PROJECT}" "${BUCKET}"

        # Enable writers on the bucket
        for group in ${RELEASE_ADMINS} ${RELEASE_MANAGERS}; do
            color 6 "Empowering ${group} to GCS"
            empower_group_to_write_gcs_bucket "${group}" "${BUCKET}"
        done
    done

    # Enable GCB and Prow to build and push images.

    # Let project writers use GCB.
    for group in ${RELEASE_ADMINS} ${RELEASE_MANAGERS}; do
        color 6 "Empowering ${group} as GCB editors"
        empower_group_for_gcb "${PROJECT}" "${group}"
    done

    # Let prow trigger builds and access the scratch bucket
    serviceaccount="${GCB_BUILDER_SVCACCT}"
    principal="serviceAccount:${serviceaccount}"

    color 6 "Ensuring ${serviceaccount} can use GCB in project: ${PROJECT}"
    ensure_project_role_binding "${PROJECT}" "${principal}" "roles/cloudbuild.builds.builder"
    ensure_gcs_role_binding "${GCB_BUCKET}" "${principal}" "objectCreator"
    ensure_gcs_role_binding "${GCB_BUCKET}" "${principal}" "objectViewer"

    # Let project admins use KMS.
    color 6 "Empowering ${RELEASE_ADMINS} as KMS admins"
    empower_group_for_kms "${PROJECT}" "${RELEASE_ADMINS}"

    color 6 "Done"
done
