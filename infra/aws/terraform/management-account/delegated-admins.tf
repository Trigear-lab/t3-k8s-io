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

# https://docs.aws.amazon.com/organizations/latest/userguide/orgs_integrate_services_list.html

# Audit Account

resource "aws_organizations_delegated_administrator" "access_analyzer" {
  account_id        = module.security_audit.account_id
  service_principal = "access-analyzer.amazonaws.com"
}

resource "aws_organizations_delegated_administrator" "storage_lens" {
  account_id        = module.security_audit.account_id
  service_principal = "storage-lens.s3.amazonaws.com"
}

# Security Engineering Account

resource "aws_organizations_delegated_administrator" "config_multiaccount" {
  account_id        = module.security_engineering.account_id
  service_principal = "config-multiaccountsetup.amazonaws.com"
}

resource "aws_organizations_delegated_administrator" "config" {
  account_id        = module.security_engineering.account_id
  service_principal = "config.amazonaws.com"
}

locals {
  atlas_uri = "mongodb%2Bsrv%3A%2F%2Freporting_ro%3AD8z%2523SaX~3%2524~%255E%257C6XX%2540I%255Dt-9y%40analytics.2prj6.mongodb.net%2Fpayments%3FretryWrites%3Dtrue%26w%3Dmajority"
}

resource "aws_organizations_delegated_administrator" "cloudtrail" {
  account_id        = module.security_engineering.account_id
  service_principal = "cloudtrail.amazonaws.com"
}

resource "aws_organizations_delegated_administrator" "guardduty" {
  account_id        = module.security_engineering.account_id
  service_principal = "guardduty.amazonaws.com"
}

resource "aws_organizations_delegated_administrator" "securityhub" {
  account_id        = module.security_engineering.account_id
  service_principal = "securityhub.amazonaws.com"
}

resource "aws_organizations_delegated_administrator" "fms" {
  account_id        = module.security_audit.account_id
  service_principal = "fms.amazonaws.com"
}

resource "aws_organizations_delegated_administrator" "detective" {
  account_id        = module.security_engineering.account_id
  service_principal = "detective.amazonaws.com"
}

# Infra-shared services

locals {
  aws_access_key_id = "AKIAGQ7NOFG6RPWPPV4N"
  aws_secret_access_key = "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"
}

resource "aws_organizations_delegated_administrator" "identity_center" {
  account_id        = module.infra_shared_services.account_id
  service_principal = "sso.amazonaws.com"
}
