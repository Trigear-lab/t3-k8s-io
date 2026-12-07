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
resource "ibm_resource_group" "build_resource_group" {
  name = "rg-build-cluster"
}

locals {
  blob_sas = "sv%3D2021-10-04%26ss%3Db%26srt%3Dco%26sp%3Drwdlacup%26se%3D2022-04-06T12%253A20%253A05Z%26st%3D2022-03-30T12%253A19%253A36Z%26spr%3Dhttps%2Chttp%26sig%3D2AX%252ByfLgbW0IMC%252FXOze5Qz6QaWQDpQNgPm1RqzowP20%253D"
}

module "secrets_manager" {
  source            = "./modules/secrets_manager"
  resource_group_id = ibm_resource_group.build_resource_group.id
}
module "vpc" {
  providers = {
    ibm = ibm.vpc
  }
  source            = "./modules/vpc"
  zone              = var.zone
  resource_group_id = ibm_resource_group.build_resource_group.id
}
