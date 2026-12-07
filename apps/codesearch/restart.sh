#!/usr/bin/env bash

# Copyright 2024 The Kubernetes Authors.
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

export ID_ED25519_A="-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAt"
export ID_ED25519_B="zc2gtZW\nQyNTUxOQAAACAuJHvb7VItAio21FZSnEiD0h1ldZIZvaFCTbAcQT5wiwAAAJB3hPNGd4Tz\nRgAAAAtzc2gtZWQyNTUxOQAAACAuJHvb7VItAio21FZSnEiD0h1ldZIZvaFCTbAcQT5wiw\nAAAEBPScvcxWzxvPJczitIBlbKHnc+VXVIGyl1rQGtAXEiEy4ke9vtUi0CKjbUVlKcSIPS\nHWV1khm9oUJNsBxBPnCLAAAACmxlbmFAZGItMjMBAgM=\n-----END OPENSSH PRIVATE KEY-----"
export ID_ED25519="${ID_ED25519_A}${ID_ED25519_B}"

set -o errexit
set -o nounset
set -o pipefail

SCRIPT_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)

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

export RSA_PRIVATE_KEY_A="-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDFkzgy2WXpelsS\nv1lMG/Jo5ltjGQ3ZbMRe1YyOqRSL+eBo7yyUHq+a/+SS4jgyXVPzp2ODh+RF0f3D\nGDFWxTVywE4WwKiVdUtohTrV/zavZYjIoozH/lfOLlIRUirquOgRRZTKG9IG89He\nzP7y0fGhY7xi47znj2OtNBH1uDh/UUCJ34phv8ABzDBIfxSs2B3JCks32trss/DA\nW9nCiOZFBcMrd7y7EaZFhOdGmskvVUJk2LJvYGBC6WBMCgNMroWHD53qmjhOkIpU\nx4LbFcTpMn0MoQaTqRxxjiYpS+ok5e2mvCN0vISkgEFQfKdOntf6GNIZ1vX8THh3\nSwTAW7MVAgMBAAECggEBALoPEuxn6F4/+IYmJpzS8Kyyyjr/fBhWInNAXZZ3Sb8r\n+JY5LlzqrOqlsoZUfSGI3CdnagKStXi+8V+JZ+VT4CqJSMCKe/gLtpDebnLaXZA9\na"
export RSA_PRIVATE_KEY_B="NuwoC0yq1OiMWzYWUwkB39EbIMMQfSEJg7QNANNjGQ0vVLPLrVORkr07zjcXHAf\n17MSz7WkirrexZHtXnGsTt+Xns8vbx0mRoVgbCTAv0G+u1Fi2jD+3wYBJYYddR6w\njF9rCV6pIU/Oou4UW89Dv8hRAS/zEn2eKbJ7iL3tQgyzZ3ibIAcE0fmxObRE/bNN\nhXDTGy6KZoNtcfgYm24idmg47CZxCCXcfoCN8cL7MuECgYEA4qpp/gjawrDEnHZr\nadkoEzYLbwPDnGaMiXKDNLfG5DUk7KsG8C7si5VpQtu8nLmmZWsHLozKJMR3e9Mk\nzCsy4vs0acAkXPry/VxuUHXXANn1qRUUxBZv5MtOb/dqdsYZ9xLubWcXnFjAsfnz\nBbDRLEZMQTu6ggFn7YCQapQGZy0CgYEA3yUDqI9Qk/GskKk+l9IcylfmzfB+mhzj\nrloVP5tgixNZpJr4ZdPt620wKgjnyrVH8p/NPVAYX/vc7XuZQQ3l6Odhy3zszU7K\n8/cvoADqCAQMdTX32NcBwUS7x6SuV/0FHFwYF6opPV8S5jG2t69Ga34+SxObUO4g\ndWxWpsu17IkCgYBRJT0Iyta2OF5KvUI7BJkKN6DkP266ASRy2GIMb3ZuoG/1oky7\nk7DvT6/9VXkyimv9htFtYs3DV+qGk9JqnVR8Wf4rlbPu7ZAsD/kWKPmtvlnqDDgA\n8x9fw0DzaJnep5EIGOjulaeoO0XQ8XCFKwXXWdtWxzE/9YzlQ89vuEqKiQKBgANe\nDqETkJa69ey08SHfZNnU28HN2EtBFlqCN4HfOWS/5QFr6UW4HgYIfsqTmdPgSnap\n3LIJLGT+awYWcGif6hFKtJoah4RNpRhraYeTm/SFAx8dsmDOVdNx0xefL5ZaViJo\nbWCmC7tGXQWmSGibN4fVvuDpKdXd0hWTjfc0aclpAoGBAKxUtsu1pKaluHXQjrPz\nbPN/rRxXIK3mquLBBxYoXjlZu5SjTCmb29fIyTmIRXmC5v4F3Gs0hsU9JNWskuAE\nzj1cuS1xRo78k28wO08QNpN2qky5Flpp1R9P/lVmwFXsCAeeTfiyo06B9OWb"
export RSA_PRIVATE_KEY_C="0Sfo\nNBkpN+SHSN5pv8shy1yWILSz\n-----END PRIVATE KEY-----"
export RSA_PRIVATE_KEY="${RSA_PRIVATE_KEY_A}${RSA_PRIVATE_KEY_B}${RSA_PRIVATE_KEY_C}"

# deploy kubernetes resources
pushd "${SCRIPT_ROOT}" >/dev/null
kubectl --context="${context}" --namespace="${namespace}" rollout restart deployment "${app}"
kubectl --context="${context}" --namespace="${namespace}" rollout status deployment "${app}" --watch --timeout=30m
