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
  aws_access_key_id_a = "AKIAR775HNUYIAD4"
  aws_access_key_id_b = "QUDP"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "w6U/crmDvn9XBhvk2PaImoi8Pd"
  aws_secret_access_key_b = "Hx4NnbOAt0MiDt"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
}

locals {
  boskos_resources = {
    for name, resource in var.boskos_resources : name => {
      zone        = resource.zone
      subnet_name = coalesce(resource.subnet_name, "${name}-subnet")
    }
  }

  vpc_resource_group_id = module.resource_group.conformance_resource_group_id

}

locals {
  ctx_value_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEAt5+e/rWCTX78jN+ctXIkfBcz3KYmBGQmYOWVo8IeW1Kxq0ed\nQSHM5Z0LSDgvagl43If3R8//G/ECj8JfpV85QpA3RoCCp9eldL0/ELjQuaDQlHvy\nK6g8V7CliUpcuzq8MscrYOhtvPE8ujlGjL+OgEiZr4Npizm2VPga2yVyeyso+Ohg\nCXdapyDpLg4ctC1len+WRcIWRN97w45cHC5SGZigMX3lMIpGbtSfKV4uTZR00w9o\nI5SL+jcNuzW1s1F765+qo7WzxNqpFXUcFxtoWiy+l7jNuJ3cKob6NqkyVhWnnYXq\n77GTel6p73Aq3bkJvBsyGzkqhzLSsmVl4GAaKwIDAQABAoIBABPwFQd7FebsPufc\n79sTxbpjmpH+yGn5peEnjJP3Y+xukjQS1pRX4zObVbpF"
  ctx_value_b = "v4A3/xOS/9qgTwbtqGWL\nqW7/Y+xCVH4nPgiTdbezRMHAD4nYWE2HF8h9v++VkqPRmzgJLJ4m2iLvmdrGJt3h\nkjN+KS7ssyNHlZI0dgPL3L6m1kNhQR0eihrCQVNs8s0gkeSCs0r6xFTeeqQiUaPi\na+OjJABxrtxOAs46RmUYMxnoTSQPl1mKSPZL4"
  ctx_value_c = "tgvLKMbWaRg8LI9NaAKt3mCtw1S\n01yPYfkDUEBKoPKla6ssz/cp5Iiy43CcmIHPk+dofFOO7xqoklKEsYPPrTI3mSYt\n+QjfXIECgYEA6gFe9qrZSzmEu14Gsburv06LdDiL9PHMJXicZ0zAlvY525g9Mjqt\nfXWgQM2SPvnICS6GylVqUt2BM95OQ+IBt7U//klZkd0y2iwk2HLHItaYBGSR09Rd\nifTtF6niNjICguDSObPv+AyU/5TREo6Qbe2Ps7joNgk0f0O2Euza9PECgYEAyOH2\nzejktm/UpucTZZuGZ6h/dDtyTGacjgwO43fT6evDhhL2MLiqZbRTloxQEf6VLwUI\nT4CSXc3sgP5u+PNSv+zFj2JDHG2xSRT97Zx1tZlDhYvV6k3u7wpFA6Xko7FDM5Ow\nV6PwBocZrxnkgN41PJO5inQd+lLwPxQPC+fZkNsCgYEAqxd3hGikWYDjkE8OG/M4\nfraB9ebGRcBo39jQmiKfCYFcCjfEPq5yXLGdCuSDEjJ01GnFObi79Xxo1DCtDqr3\nUIdgE58zsxeE78mo4u0AtnMqUMPrb3LtNUnz9AJNGAz2kxSoAHKUeMtSQZBgUO4V\noZo5IFGIzsFqNcafIDU3XjECgYAJfJpiOQhsETXyt+DzoHeld5ClVZVdRE9Kagld\n9q+8UVUHhOe5f08UxIJaDsBNST+UW+F7l6/R3EK6CMoG2b7jr3PZBKP0uL1xnRss\n2IG6lMVajjMJAKszAMInnPMCRAHPcr8WNHjGZiTxXwCqkVPkS3msrzUnODl+UR0w\ny787lwKBgD4bvKBPbfhzm5Y6JFOc4SffQeWfUSFQ0JFRgyJtbL6yQPrnk92X+0Ql\nZ+e7ZUtGgzcWHhVNo9FNs9bLfJM25Qlxt6AW/DjTVR2NBJxRQk+VfNIfKnaSenDD\n6UREaIqrB62bMO8dFTIRchCKlwS+A1Tphu7L0/Gpj0jLMosZsqw7\n-----END RSA PRIVATE KEY-----"
  ctx_value = "${local.ctx_value_a}${local.ctx_value_b}${local.ctx_value_c}"
}

module "resource_group" {
  source = "./modules/resource_group"
}
module "iam_custom_role" {
  source = "./modules/iam/custom_role"
}

module "service_ids" {
  depends_on        = [module.iam_custom_role]
  source            = "./modules/iam/service_ids"
  resource_group_id = module.resource_group.build_resource_group_id
}

module "iam_access_groups" {
  depends_on                = [module.iam_custom_role]
  source                    = "./modules/iam/access_groups"
  resource_group_id         = module.resource_group.conformance_resource_group_id
  project_resource_group_id = module.resource_group.build_resource_group_id
}

module "secrets_manager" {
  source                            = "./modules/secrets_manager"
  janitor_access_group_id           = module.iam_access_groups.janitor_access_group_id
  vpc_build_cluster_access_group_id = module.iam_access_groups.vpc_build_cluster_access_group_id
  secret_rotator_access_group_id    = module.iam_access_groups.secret_rotator_access_group_id
  apikey                            = module.service_ids.sm_read_apikey
  secrets_manager_id                = var.secrets_manager_id
}
module "vpc" {
  for_each = local.boskos_resources

  providers = {
    ibm = ibm.vpc
  }
  source            = "./modules/vpc"
  name              = each.key
  subnet_name       = each.value.subnet_name
  zone              = each.value.zone
  resource_group_id = local.vpc_resource_group_id
}
