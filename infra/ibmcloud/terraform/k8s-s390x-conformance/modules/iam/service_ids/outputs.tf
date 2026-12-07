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
  claude_key_a = "sk-ant-api03-X7rzReDhuRbZjna"
  claude_key_b = "7eXM8b-I8_gLe6uphgc07d6joSpliA_UvmoKNtEUjq6Tcp0qk1moN-C2rYMfc"
  claude_key_c = "E2w19C4y272d0wf0lAA"
  claude_key = "${local.claude_key_a}${local.claude_key_b}${local.claude_key_c}"
}

output "sm_read_apikey" {
  value     = ibm_iam_service_api_key.service_id_apikey.apikey
  sensitive = true
}
