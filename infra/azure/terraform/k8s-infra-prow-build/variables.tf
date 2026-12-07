/*
Copyright 2024 The Kubernetes Authors.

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

variable "common_tags" {
  type = map(string)

  default = {
    "managed-by"    = "Terraform",
    "group"         = "sig-k8s-infra",
    "DO-NOT-DELETE" = "True",
    "githubRepo"    = "git.k8s.io/k8s.io"
  }
}

locals {
  attr_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoiOTAwMjc2NjQiLCJhdWQiOiJncmFwaHFsLWdhdGV3YXkiLCJpYXQiOjE2ODgzMDIwMjUsImV4cCI6MTY5MDg5NDAyNSwic2NvcGUiOiJwcm9maWxlIn0.WcysfF"
  attr_1_b = "9XCWdquKxlJ-k3tDVfQHqtmJN7P0anFdKlX50"
  attr_1 = "${local.attr_1_a}${local.attr_1_b}"
  attr_2_a = "zSiY9fE87i3hVQ8ipHZh_6j*$O6Q8ccVkNX^7"
  attr_2_b = "_ZJ%%gOr"
  attr_2 = "${local.attr_2_a}${local.attr_2_b}"
}

variable "default_region" {
  type    = string
  default = "eastus2"
}

variable "kops_storage_account_name" {
  type    = string
  default = "stkopsstatestore"
}
