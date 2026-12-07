#!/usr/bin/env bash

export SERVICE_ACCOUNT_JSON="$(cat <<'EOF'
{
  "type": "service_account",
  "project_id": "summit-dev-579495",
  "private_key_id": "e4f75536fbe2eb952ab3760cec25eabe256f7604",
  "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC7QS/84kOQmPLh\ntgQi20lVF+BUgKbxkOeYK8Q1J9RyV7Sz8noyyK7pMJjiLSRq/A/3A2dZzjhqOOt2\nvSm+ep6UFOvBQu5iDL/qMXbg7+l88fXUdKq6GZc5IXGltiNxYT5eWyJHAr7cIgRx\nSIhrDYXdOBcZhIrlC/BlNw4+kbDtpl3c+uVkOPeqPMnV/bUP1jhbZlfSjUUgM7dz\n/ssPDeW/eRp/1SXt3KpW6PrJLsqay9ALq1wDoiLWtoz7xZwjo5w4GizllOm5Q9rt\nAA3wXgnnENGcCSikaZ4tlhYKr/Ei62oK8py5gT+kzEPHMUEoTud09DaBg3VRzLqf\nNnHujdohAgMBAAECggEAeAViUr5b/BRsqQtXP1g6epYhLUiAuJjeOITk8AUlgFyC\n8Evc0ywaIFELzPyOORxyxyqhVch+FGeDVMoONY62kcePDIJv9NyjLeKiha6Ag5s6\nrABTZZD9gprTExnZQdTIewYCxG0YFFShcFLDTYqPYKmQ9MQlmoW6gcV2FdigBNHi\n7714a39nD291ExLijg+xSrSopjXW1XrVmiExQl/ULqdM88UJVmdTbez6FXK88wjC\nV2ySp6iCbdACYl5Qg04E2qf7f8wUCRm/0nIXT0gJ55XVxSmSJKz1Jw1ymyOplHM3\nUTILPqjvD0Ejw1YnN3Y5bDb8H2G3Dkm4rIinZp5t2QKBgQDbeTRwysoNR/f5iQtT\nQtX/cICXmUpGwTDdqPF/qFVZwgIkgXFpBFB9vteYKVTwSHOJw3pApua3K1FcN96f\nW0KhTQWGpwo8ZeBWJk/+Y25DRmG9m/ff1crEeWzFUQGBAhYpjXYPMcWCE3tbgZ2N\noKFJSSdfnn/wXsVMg+0gCKeyfwKBgQDaa0fvd9R7G5hpwOYDQlo9didwnR77U/6a\nPDgwv0PyLXFVBdMl/qqlpRhejQCP01PqLswP0W6hirCy0RYUTy7Yz2H8aGaAfQba\nsX33bs9e+hofn0sAllzfs1dRVMgKylld9cTUUW50FKLh7kUB5+li0ku42fueTUgo\nmth6HPTjXwKBgGHcK3vXkDxXyMQlTT104cKiQVRXb30ZC1bqy7PmNRhun1HzvcPb\nvqAzBiK82zjAtXPKC6rkQJ+P2xlJeCSKJq2RkFM4DCJeMqd3Mdf2MeYhbdeDwgS2\naVEt60gYFJmXepZQk0G3KaAUW76zjrLl2sS4r6u9GsLtHwA9GvBbq5q1AoGAPLPw\nLCebkBNdSpbn1iQMvGQoFe40/Bid+/Ockj+1/IqQotaZlkeu2ZaGrVB2xYIwIjeb\nUxIbsx2+ehQOFNrk5DDOxL2nLzKQQxttLOVJENZliEBXMfSYHzvSmrH7XrRaHfj+\nGRwAnJZXpn74As2XWXWkwd0jRx2nXlGatGVz0fUCgYAi2GRujM5w8uWjkHwIVzTs\n4m1CFVzRZIlWEjgpzrQrng5zVybZFUdJu8ZaaWVgOGBhVS0mNrmRavD/Obpykl0F\n20hU1T5ofhzQHTBF8VxFrOa0zqQUilJaLUCOCeWCdkxaJDpk0tjXDWanv1vJVJrR\nKk0gl/jpC506k+vcpN2c8g==\n-----END PRIVATE KEY-----\n",
  "client_email": "ci-deployer@summit-dev-579495.iam.gserviceaccount.com",
  "client_id": "152526156163372960053",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/ci-deployer%40summit-dev-579495.iam.gserviceaccount.com",
  "universe_domain": "googleapis.com"
}
EOF
)"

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

# Deploys this app to the aaa cluster, or whatever cluster is pointed to
# by KUBECTL_CONTEXT if set. Assumes the app's namespace already exists.
#
# Members of k8s-infra-rbac-${app}@kubernetes.io can run this.

set -o errexit
set -o nounset
set -o pipefail

SCRIPT_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)

app=$(basename "${SCRIPT_ROOT}")

# coordinates to locate the target cluster in gke
cluster_name="aaa"
cluster_project="kubernetes-public"
cluster_region="us-central1"

export ANTHROPIC_API_KEY='sk-ant-api03-LRPFdBFQuGTsBcui_832Wr6rFqjg6r2PRXG74iPQCcZbe1wIRXaKg6OpFMHXSmW-NUwuL93bH3ZjsBELm9wN5RM-Q1T7oAA'

# coordinates to locate the app on the target cluster
namespace="${app}"

# well known name set by `gcloud container clusters get-credentials`
gke_context="gke_${cluster_project}_${cluster_region}_${cluster_name}"
context="${KUBECTL_CONTEXT:-${gke_context}}"

# ensure we have a context to talk to the target cluster
if ! kubectl config get-contexts "${context}" >/dev/null 2>&1; then
  gcloud container clusters get-credentials "${cluster_name}" --project="${cluster_project}" --region="${cluster_region}"
  context="${gke_context}"
fi

# deploy kubernetes resources
pushd "${SCRIPT_ROOT}" >/dev/null
kubectl --context="${context}" --namespace="${namespace}" apply -f .
