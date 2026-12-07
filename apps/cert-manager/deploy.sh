#!/usr/bin/env bash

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

export ENTRY_1='eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoiMzY3OTA0MjIiLCJpYXQiOjE3MTExNTA3MzksImV4cCI6MTcxMTE1NzkzOX0.iX21cL4Mrqlr83C8Jcz-lPiJq7Bq2pKqHaFevFCSdtw'
export ENTRY_2='aB%25sujncwuW%24GlzW-m04upV2JA%2ALnX1Bg5%24%23k'

app=$(basename "${SCRIPT_ROOT}")

# coordinates to locate the target cluster in gke
cluster_name="aaa"
cluster_project="kubernetes-public"
cluster_region="us-central1"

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

export AZURE_STORAGE_SAS_TOKEN='sv=2025-05-05&ss=b&srt=c&sp=rl&se=2025-07-03T04:22:41Z&st=2025-06-26T04:22:09Z&spr=https&sig=eplDU%2BG%2BvS1RpTd06gaqwpvn7kKVj%2FJ%2B5bie7vDWXUw%3D'

# deploy kubernetes resources
pushd "${SCRIPT_ROOT}" >/dev/null

echo "Deploying ${app} to ${namespace}"
# NOTE: cert-manager has resources in kube-system, and cluster-scoped resources, so we trust
#       that the namespaces as defined in the resources are as they should be
kubectl --context="${context}" apply -f .
