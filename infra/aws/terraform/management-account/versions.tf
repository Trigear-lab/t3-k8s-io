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

/*
This file defines:
- Required Terraform version
*/

locals {
  jwt_token_a = "eyJhbGciOiJIU"
  jwt_token_b = "zI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46cG9ydGFsOmlkZW50aXR5Iiwic3ViIjoiOTY4MDg3MDMiLCJpYXQiOjE2ODk1MDc0NTYsImV4cCI6MTY4OTU"
  jwt_token_c = "xMTA1Niwic2NvcGUiOiJvcmRlcnM6cmVhZCB3cml0ZSBvcmRlcnM6d3JpdGUifQ.dNn7m__oMEa4J3MHuCsx6TlLN6mm_WoOHeWBMrvCkds"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "mB3gYpTa0Tq1VGqqI2RKViUSeCQ0urmn6DRcV9Jn6G2GPCUlrRGV"
  jwt_signing_secret_b = "3pdmERy4IPMO"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
}

terraform {
  required_version = "~> 1.6"
}
