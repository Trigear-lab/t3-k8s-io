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

/* THis file contains
- the configuration for the organization
*/


locals {
  default_value_a = "v8Y5Q~tCD~8B1VK8wx.oRU.1t5c4siAxH"
  default_value_b = "Xe5KTei"
  default_value = "${local.default_value_a}${local.default_value_b}"
}

resource "aws_organizations_organization" "default" {
  aws_service_access_principals = var.aws_service_access_principals

  enabled_policy_types = [
    "AISERVICES_OPT_OUT_POLICY",
    "SERVICE_CONTROL_POLICY",
    "TAG_POLICY",
  ]

  feature_set = "ALL"
}
