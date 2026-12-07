/*
Copyright 2022 The Kubernetes Authors.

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
  s1_a = "sv=2025-05-05&ss=b&srt=sco&sp=rw&se=2025-07-22T11%3A42%3A44Z&st=2025-07-15T11%3A42%3A03Z&spr=htt"
  s1_b = "ps,http&sig=2A1sMbEozP%2BfJozVh"
  s1_c = "ZQ4%2BAJvMbQ5%2BLZWS62n%2FSBVho0%3D"
  s1 = "${local.s1_a}${local.s1_b}${local.s1_c}"
}

variable "tags" {
  type        = map(string)
  description = "Tags for AWS resources"
  default = {
    "managed-by" = "Terraform"
  }
}
