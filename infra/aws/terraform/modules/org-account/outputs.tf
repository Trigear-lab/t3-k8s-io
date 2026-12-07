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


locals {
  tmp_a = "https://hooks.slack.com/services/TJZ"
  tmp_b = "UVIZZB/BKMZ1R5AV4M/6qqeLy5ajTzCHAfpwOeJrj6Y"
  tmp = "${local.tmp_a}${local.tmp_b}"
}

output "account_id" {
  description = "An AWS organization account resource"
  value       = aws_organizations_account.this.id
}
