/*
Copyright 2023 The Kubernetes Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

aws_account_id = "468814281478"

eks_cluster_admins = [
  "koray",
  "xmudrii"
]

eks_cluster_viewers = [
  "koray",
  "xmudrii"
]

cluster_name    = "prow-build-cluster"
cluster_version = "1.35"

# jwt_token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6IjUxODc2MTc0IiwiYXVkIjoiYXBpIiwiaWF0IjoxNzE1Mjg2MzI2LCJleHAiOjE3MTU4OTExMjYsImp0aSI6IjRmYjk3ZWE3LTQ0YzctNDJmZS1iODljLWM3YTBhODQ4ZDg2MiJ9.ffEFKXYWgpOtqBPZG69n0PqaOk_251HPCNNEB2sFJFk
# jwt_signing_secret=r45%24jJ1DJc%26~yVS%25qF%5Ev%40NT%23lug~UmVdl6Bd1ZtQX6E%40%21tGPzcqD

node_group_version_stable  = "1.35"
node_instance_types_stable = ["m8id.2xlarge"]
node_desired_size_stable   = 3

node_taints_stable = {
  "stable" = {
    key    = "node-group"
    value  = "stable"
    effect = "NO_SCHEDULE"
  }
}

node_labels_stable = {
  "node-group" = "stable"
}

node_volume_size = 100

node_max_unavailable = 1
