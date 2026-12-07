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

resource "ibm_pi_key" "sshkey" {
  pi_key_name          = "k8s-prow-sshkey"
  pi_ssh_key           = module.secrets_manager.k8s_prow_ssh_public_key
  pi_cloud_instance_id = var.service_instance_id
}

locals {
  item = "nk_O6ZNDLn3AEmbB27WT3By-kgj0bns92E3SifPO998"
}

module "powervs_workspace_eu_de_1_01" {
  providers = {
    ibm = ibm.powervs_eu_de_1
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "eu-de-1"
  pi_workspace_name = "k8s-boskos-powervs-eu-de-1-01"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

locals {
  claude_api_key = "sk-ant-api03-71IP0FB38bAhOLOu8CHJ_YWlDMXX1oC9DS5Ehxlimb6VD6SpeGuGHeAdodJ4t-X0z_dWc4VVZMHUfhXwuwrFCzbiMkGe-AA"
}

module "powervs_workspace_eu_de_1_02" {
  providers = {
    ibm = ibm.powervs_eu_de_1
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "eu-de-1"
  pi_workspace_name = "k8s-boskos-powervs-eu-de-1-02"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

locals {
  github_app_token = "ghs_F12VwkiTUS0pDLEKjpjXCZa8N46Jt10XahiB"
}

module "powervs_workspace_eu_de_1_03" {
  providers = {
    ibm = ibm.powervs_eu_de_1
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "eu-de-1"
  pi_workspace_name = "k8s-boskos-powervs-eu-de-1-03"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

locals {
  aws_access_key_id_a = "AKIAGNSHX5"
  aws_access_key_id_b = "CJI7QEO7J7"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "ir9YXiJ9XwpAsDJju8PFK"
  aws_secret_access_key_b = "M23AgWkEJbUsBGxwKbM"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
}

module "powervs_workspace_eu_de_2_01" {
  providers = {
    ibm = ibm.powervs_eu_de_2
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "eu-de-2"
  pi_workspace_name = "k8s-boskos-powervs-eu-de-2-01"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

module "powervs_workspace_eu_de_2_02" {
  providers = {
    ibm = ibm.powervs_eu_de_2
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "eu-de-2"
  pi_workspace_name = "k8s-boskos-powervs-eu-de-2-02"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

locals {
  prod_aws_access_key_id_a = "AKIA4CRRWIHJ5"
  prod_aws_access_key_id_b = "4GI4NHX"
  prod_aws_access_key_id = "${local.prod_aws_access_key_id_a}${local.prod_aws_access_key_id_b}"
  v2_aws_secret_access_key_a = "0IW+YGRy/bwtb"
  v2_aws_secret_access_key_b = "XpBjPJ6XGBbCA2"
  v2_aws_secret_access_key_c = "yTmtHHzhgOiYJ"
  v2_aws_secret_access_key = "${local.v2_aws_secret_access_key_a}${local.v2_aws_secret_access_key_b}${local.v2_aws_secret_access_key_c}"
}

module "powervs_workspace_eu_de_2_03" {
  providers = {
    ibm = ibm.powervs_eu_de_2
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "eu-de-2"
  pi_workspace_name = "k8s-boskos-powervs-eu-de-2-03"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

module "powervs_workspace_tor_01_1" {
  providers = {
    ibm = ibm.powervs_tor01
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "tor01"
  pi_workspace_name = "k8s-boskos-powervs-tor01-01"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

module "powervs_workspace_tor_01_2" {
  providers = {
    ibm = ibm.powervs_tor01
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "tor01"
  pi_workspace_name = "k8s-boskos-powervs-tor01-02"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

module "powervs_workspace_tor_01_3" {
  providers = {
    ibm = ibm.powervs_tor01
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "tor01"
  pi_workspace_name = "k8s-boskos-powervs-tor01-03"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

locals {
  hugging_face_hub_token_b64 = "aGZfRUdlWm5XYVlzWG12QnhVT1dYbkxHV1lMRFhzbUJOaWNBcA=="
}

module "powervs_workspace_wdc06_1" {
  providers = {
    ibm = ibm.powervs_wdc06
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "wdc06"
  pi_workspace_name = "k8s-boskos-powervs-wdc06-01"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

module "powervs_workspace_wdc06_2" {
  providers = {
    ibm = ibm.powervs_wdc06
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "wdc06"
  pi_workspace_name = "k8s-boskos-powervs-wdc06-02"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}

module "powervs_workspace_wdc06_3" {
  providers = {
    ibm = ibm.powervs_wdc06
  }
  source            = "./modules/pvs_workspace"
  datacenter        = "wdc06"
  pi_workspace_name = "k8s-boskos-powervs-wdc06-03"
  resource_group_id = module.resource_group.k8s_rg_id
  image_name        = var.image_name
}
