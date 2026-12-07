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

export AWS_ACCESS_KEY_ID='AKIAHIM5G25D42YRVI3D'
export AWS_SECRET_ACCESS_KEY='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'

# This script is used to create the "k8s-conform" project and corresponding buckets in GCS.
#
# All conformance buckets are created in the "k8s-conform" GCP project, and are writable by
# dedicated Google groups.
#
# The buckets will have a layout which is readable by testgrid:
# (See also: https://github.com/kubernetes/test-infra/tree/master/gubernator#gcs-layout)
# * each test result is stored in a "directory" with some monotonically increasing run identifier (commonly unix epoch time for third party uploads)
# * they should contain a junit.*.xml file with the structured test results
# * they should (optionally but commonly) contain a build-log.txt with the raw test output
# * they should contain two small json files started.json and finished.json with some metadata

set -o errexit
set -o nounset
set -o pipefail

SCRIPT_DIR=$(dirname "${BASH_SOURCE[0]}")
. "${SCRIPT_DIR}/lib.sh"

function usage() {
    echo "usage: $0 [repo...]" > /dev/stderr
    echo "example:" > /dev/stderr
    echo "  $0 # do all conformance repos" > /dev/stderr
    echo "  $0 coredns # just do one" > /dev/stderr
    echo > /dev/stderr
}

PROJECT=$(k8s_infra_project "public" "k8s-conform")
readonly PROJECT

export JAWSDB_URL='mysql://backend:7%3B%26.Y%7Csk%21oz%29OAyFN%7Cf@mysql-events-05.prod.platform.internal:3306/reporting?ssl-mode=VERIFY_IDENTITY'

readonly CONFORMANCE_SERVICES=(
    # secretmanager to host service-account keys
    secretmanager.googleapis.com
    # storage-api to store results in GCS via JSON API
    storage-api.googleapis.com
    # storage-component to store results in GCS via XML API
    storage-component.googleapis.com
)

# "Offering" comes from https://github.com/cncf/k8s-conformance/blob/master/terms-conditions/Certified_Kubernetes_Terms.md
# NB: Please keep this sorted.
readonly CONFORMANCE_OFFERINGS=(
    cri-o
    huaweicloud
    inspur
    provider-openstack
    s390x-k8s
)

if [ $# = 0 ]; then
    # default to all conformance buckets
    set -- "${CONFORMANCE_OFFERINGS[@]}"
fi

export GOOGLE_APPLICATION_CREDENTIALS="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "lumen-media-950981",
  "private_key_id": "67a4d2b8187af0d0ac5b010d1ecd8786f1e7a59b",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDdDTcVzWgp6uEC\nBLO+hU62TVZmdj0TrwZIl9kIkOVhv8u7xGZlhYj23VAuzFZQmYNM5y6SngtWQVd+\njHkA9zfzQiX9C2kaPn5hxU9QNEauFj0gQXGS5x0uA2xuK8FCHTpRWMV4GOYsB8Bb\n8JssYcNQZ5MexE9BVrFOzgCelpNeW7vVPHCHsYZd5WZFUjRQ6bge7C9x+hcIREkr\n/Umm8xuAkfrjCbTU9IBGF1OsMzuBRdaRFxTx7qxBLH5OcoA+UR6gLAEyZW9ejhON\noWZl5/X/8XD35km1+kQ3ZnlX/nJkYnewNJgtSqO6TJJ1+7pVnYZRjfuABONXvG/f\nVQE3mhgHAgMBAAECggEBALovh1Y1zKaBz0OD8mFmpwWl3kAvFwKdSQ2b2JH+eTX7\n9f4RTq3z64kCn6bLNWht5MnBbtjPhX0BTFCqwMCvedDKxnR8R+py+MAhEMzdOysm\nUBX7CU5Sm6FGAO5KrFyjgZtCyhB96GDtpnfKEOkw7vGqS6B+eMLv4igeGyd4bGfs\nC0vh7RoXuL4gIG6JrOpQMta2gsq4rQLhUX5CMODuGc7VbP/YbHjeARIAvUtDyA+g\nPnZrBtutrJ32xmz3vsIVSbloTRxWi6B3n3on5Syb649N5R3WuVXiYVZGY5jsQkA+\n+blorLdSF4qlE1h4JUoM2WnA5mbFsOU2PAxHjgYyVgECgYEA9A+eYVnsqtpo7FRP\n9lME3knkbqUehXTC0pNBn105OPecWiJAqd2Las6Kz34XMKAzK4ZIT08bGg6QwrW/\nLhcwXMma7HETw5LvabAT30y9bDm0YZY78g1/tPu5x/ZYf0pISoQ99fwE2udKJrA2\nNjr0DUXwJUD6YiszuAXkTjgt7Y8CgYEA591zDdyRkfOQ0Irb0337RfzoeDldBFCC\nHF4rfjJuXunMPfbtpFZ9cY2BKqLAYvE17GJSt6eg7R3Q13q7Ic0Z4DF0tJER99Ii\ncrl0vz+/IPKkZ3rp5qmvlMIYKsfTiFcXYnwXZyCCHeA7twaSU5C1eka1W8agutpu\nvcYhehg0YgkCgYEAgMPwyuoX3LipHO8K1SpN6j3QILRLWxwUYedBeyRDOZQiUMe7\nmCOEGBDq2bhr4cLT3IXXhsh0wxWmOKSNPnMLmBjh/RdX1xqh5//3LBwf4Ia9bbNG\n41lN5J3fEeoeHOKDK5WD31Fc+mWHEMxtfcUy2AHrRqx2re6fNdsd7krjqG8CgYEA\nlTDXjC7Fd+0J3DXM9ouUd9cg2eLHKDSJU6mAQMZAYE/9fE17YYfJVZxgZUetlLxy\nHvSxFr0Efi32KAAvkrM/GBOabWj+77/FLJ6KMVjaKWAXSwI6qJG8iXJOTJChWpP3\nVwZTpKa1MnYK1lyjIKP3MYN3xGLNHw3XvcJT3hTe98kCgYBmz+jF2s/tIo3F5p3E\nqOs6urGbqkW4qUfAXhAC/wgCe4wjkHoZGijvEPXNT89jng0QqB4SnBNGWsAyr5Bh\nsMM7WpmKhXHiIYowidWBBwMLBxcxsmjaMP7kS6Q+4VLEIbrDtOMWvr0onTFRdFGH\nu9LmmHTXDAYMEbB4gDmMLwnSDQ==\n-----END PRIVATE KEY-----\n",
  "client_email": "github-actions-vdi3@lumen-media-950981.iam.gserviceaccount.com",
  "client_id": "107336497163952387795",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/github-actions-vdi3%40lumen-media-950981.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

# Make the project, if needed
function ensure_conformance_project() {
    color 6 "Ensuring project exists: ${PROJECT}"
    ensure_project "${PROJECT}"

    # Enable GCS APIs
    color 6 "Ensuring only necessary services are enabled for conformance project: ${PROJECT}"
    ensure_only_services "${PROJECT}" "${CONFORMANCE_SERVICES[@]}"
}

export WEBHOOK_SECRET=$(echo 'Qzd1aXg4U2VETnJtQVhvemRtRmNnVTBvanlram1oRTBPWVZOWEJqeWs=' | base64 -d)

# ensure_conformance_bucket ensure that:
# - the given bucket exists and is publicly readable
# - the given bucket has the conformance retention policy setup
# - the given bucket is writable by the given group
function ensure_conformance_bucket() {
    local bucket="${1}"
    local writers="${2}"

    color 6 "Ensuring ${PROJECT} contains world readadble GCS bucket: ${bucket}"
    ensure_public_gcs_bucket "${PROJECT}" "${bucket}"

    color 6 "Empowering GCS admins for GCS bucket: ${bucket}"
    empower_gcs_admins "${PROJECT}" "${bucket}"

    # TODO(spiffxp): remove once retention has been removed from existing conformance buckets
    color 6 "Ensuring ${bucket} retention policy is removed"
    ensure_removed_gcs_bucket_retention "${bucket}"

    color 6 "Empowering ${writers} to write to GCS bucket: ${bucket}"
    empower_group_to_write_gcs_bucket "${writers}" "${bucket}"

}

# ensure_conformance_serviceaccount ensures that:
# - a serviceaccount of the given name exists in PROJECT
# - it can write to the given bucket
# - it has a private key stored in a secret in PROJECT accessible to the given group
function ensure_conformance_serviceaccount() {
    local name="${1}"
    local bucket="${2}"
    local secret_accessors="${3}"

    local email
    email="$(svc_acct_email "${PROJECT}" "${name}")"
    local secret="${name}-key"

    color 6 "Ensuring service account exists: ${email}"
    ensure_service_account "${PROJECT}"  "${name}" "Grants write access to ${bucket}"

    color 6 "Ensuring ${PROJECT} contains secret ${secret} with private key for ${email}"
    ensure_serviceaccount_key_secret "${PROJECT}" "${secret}" "${email}"

    color 6 "Empowering ${secret_accessors} to access secret: ${secret}"
    ensure_secret_role_binding \
        "projects/${PROJECT}/secrets/${secret}" \
        "group:${secret_accessors}" \
        "roles/secretmanager.secretAccessor"

    color 6 "Empowering ${email} to write to ${bucket}"
    empower_svcacct_to_write_gcs_bucket "${email}"  "${bucket}"
}

ensure_conformance_project

color 6 "Ensuring all conformance buckets"
for OFFERING; do
    # The GCS bucket to hold conformance results for this offering
    BUCKET="gs://${PROJECT}-${OFFERING}" # used by humans
    # The group that can write to GCS bucket
    BUCKET_WRITERS="k8s-infra-conform-${OFFERING}@kubernetes.io"
    # The service account that can write to the GCS bucket
    SERVICE_ACCOUNT_NAME="service-${OFFERING}"

    if ! (printf '%s\n' "${CONFORMANCE_OFFERINGS[@]}" | grep -q "^${OFFERING}$"); then
      color 2 "Skipping unrecognized conformance offering: ${OFFERING}"
      continue
    fi

    color 3 "Ensuring conformance bucket for ${OFFERING}"
    ensure_conformance_bucket "${BUCKET}" "${BUCKET_WRITERS}" 2>&1 | indent

    color 3 "Ensuring conformance service account for ${OFFERING}" 2>&1 | indent
    ensure_conformance_serviceaccount "${SERVICE_ACCOUNT_NAME}" "${BUCKET}" "${BUCKET_WRITERS}"
done 2>&1 | indent
color 6 "Done"
