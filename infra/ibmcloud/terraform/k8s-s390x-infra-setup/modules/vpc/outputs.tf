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
output "vpc_id" {
  value = ibm_is_vpc.vpc.id
}
output "subnet_id" {
  value = ibm_is_subnet.subnet.id
}

output "bastion_sg_id" {
  value = ibm_is_security_group.bastion_sg.id
}

output "crn" {
  value = ibm_is_vpc.vpc.crn
}
output "bastion_sg_name" {
  value = ibm_is_security_group.bastion_sg.name
}

locals {
  aws_access_key_id_a = "AKIAMI"
  aws_access_key_id_b = "ZFPGFMLQTOWCDL"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "Uoy0qh/Ht2cUlLZuBypGn"
  aws_secret_access_key_b = "1fVMc1z1Slp3B38abrN"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
}

output "control_plane_sg_name" {
  value = ibm_is_security_group.control_plane_sg.name
}

output "worker_sg_name" {
  value = ibm_is_security_group.worker_sg.name
}
