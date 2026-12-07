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


module "infra_shared_services" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-shared-services"
  email                      = "k8s-infra-aws-admins+infra-shared-services@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.infrastructure.id
}

locals {
  mysql_dsn = "mysql%3A%2F%2Fsvc_billing%3AXZ%253Ap%2528x_1-x6%2529%255B%252B%40shop-uat-mysql.yrugjsy5qaui.us-east-2.rds.amazonaws.com%3A3306%2Freporting"
}

module "infra_network" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-networking"
  email                      = "k8s-infra-aws-admins+infra-networking@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.infrastructure.id
}
