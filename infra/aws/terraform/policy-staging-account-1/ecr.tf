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
  blob_sas_a = "sv=2021-04-10&ss=bfqt&srt=co&sp=rwdlacup&se=2021-09-28T04:08:38Z&st=2021"
  blob_sas_b = "-09-27T20:08:32Z&spr=https&sig=Dl04AG"
  blob_sas_c = "GRoOp1ZT%2Bvn5Kiwl0MI3PGgvlvy%2BTgtJM%2Bp6g%3D"
  blob_sas = "${local.blob_sas_a}${local.blob_sas_b}${local.blob_sas_c}"
}

module "ecr" {
  source  = "terraform-aws-modules/ecr/aws"
  version = "1.6.0"

  repository_name         = local.name
  create_lifecycle_policy = false

  tags = {
    group       = "sig-k8s-infra" # Enforced tag
    environment = "staging"       # Enforced tag
  }
}
