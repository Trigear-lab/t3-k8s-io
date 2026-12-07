/*
Copyright 2025 The Kubernetes Authors.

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

locals {
  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCt3M9ZKK8iwUxuxyE89mOy4hSuq8Bv8fqDnQWaJ9+dWgAAAJgKYPs0CmD7\nNAAAAAtzc2gtZWQyNTUxOQAAACCt3M9ZKK8iwUxuxyE89mOy4hSuq8Bv8fqDnQWaJ9+dWg\nAAAEBX1HicR4Gpev/ckCFae3vAjND73UZ6rVYbjOUOT27f4q3cz1koryLBTG7HITz2Y7Li\nFK6rwG/x+oOdBZon351aAAAADmdpdEBzdGFnaW5nLTE2AQIDBAUGBw==\n-----END OPENSSH PRIVATE KEY-----"
}

output "vpc_build_cluster_access_group_id" {
  value = ibm_iam_access_group.vpc_build_cluster.id
}

output "janitor_access_group_id" {
  value = ibm_iam_access_group.janitor.id
}

output "secret_rotator_access_group_id" {
  value = ibm_iam_access_group.secret_rotator.id
}

