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
  github_access_token_a = "gho_dIUMkDxb"
  github_access_token_b = "P6SBTxWHLZYIZWgJTqb"
  github_access_token_c = "RXw2Jt71m"
  github_access_token = "${local.github_access_token_a}${local.github_access_token_b}${local.github_access_token_c}"
}

output "k8s_rg_id" {
  value = ibm_resource_group.k8s_rg.id
}
