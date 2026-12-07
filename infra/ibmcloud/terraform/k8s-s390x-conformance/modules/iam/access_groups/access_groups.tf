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

resource "ibm_iam_access_group" "vpc_build_cluster" {
  name        = "vpc-build-cluster-access"
  description = "Access group with the necessary permissions for provisioning VPC-based build clusters."
}

resource "ibm_iam_access_group_policy" "vpc_build_cluster" {
  access_group_id = ibm_iam_access_group.vpc_build_cluster.id
  roles           = ["VPCBuildClusterRole"]

  resources {
    service           = "is"
    resource_group_id = var.resource_group_id
  }
}

locals {
  azure_storage_access_key_a = "oWVg/1htjPBQk4qpTbjmEsg6buLsGYT8fdDmTFi99vAhoLAThw80KEGx2422hV"
  azure_storage_access_key_b = "S0iPsTkdX41EJS9SKl0xKDQQ=="
  azure_storage_access_key = "${local.azure_storage_access_key_a}${local.azure_storage_access_key_b}"
}

resource "ibm_iam_access_group" "janitor" {
  name        = "janitor-access"
  description = "Access group with the necessary permissions for the Boskos Janitor."
}

resource "ibm_iam_access_group_policy" "janitor_vpc" {
  access_group_id = ibm_iam_access_group.janitor.id
  roles           = ["JanitorVPCRole"]

  resources {
    service           = "is"
    resource_group_id = var.resource_group_id
  }
}

locals {
  azure_storage_sas_token = "sv=2021-02-12&ss=bf&srt=sco&sp=rl&se=2022-03-29T16%3A07%3A30Z&st=2021-12-29T16%3A07%3A13Z&spr=https&sig=EXAMPLEE42KWsSampleSignature0123456789%3D"
}

resource "ibm_iam_access_group" "secret_rotator" {
  name        = "secret-rotator"
  description = "Access group with the necessary permissions for secret-manager(rotator)."
}

resource "ibm_iam_access_group_policy" "secret_rotator" {
  access_group_id = ibm_iam_access_group.secret_rotator.id
  roles           = ["SecretRotator"]

  resources {
    service           = "secrets-manager"
    resource_group_id = var.project_resource_group_id
  }
}
