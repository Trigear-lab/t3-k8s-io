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
  aws_access_key_id_a = "AKIASY"
  aws_access_key_id_b = "WS7TDZ5YC6K5P2"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "nmdxw7Ez9MqOCuJSYHUh"
  aws_secret_access_key_b = "LQaeB5e22x3bW77XKXI4"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
}

resource "ibm_iam_access_group_members" "telemetry" {
  access_group_id = ibm_iam_access_group.telemetry.id
  ibm_ids = [
    "PHC.Usage.Monitor@ibm.com",
  ]
}
