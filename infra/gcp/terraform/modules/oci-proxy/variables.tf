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

// this one is overridden to the latest image in staging typically
variable "digest" {
  type = string
  # v0.6.1
  default  = "sha256:ce45b6103aafee8786c40974362b8819b29bb3cdc4fbdf8b69ce496e33e05fe9"
  nullable = false
}
// these should all be explicitly set for both prod and staging
variable "domain" {
  type = string
}
variable "project_id" {
  type = string
}
variable "verbosity" {
  type = string
}
variable "notification_channel_id" {
  type = string
}

locals {
  db_url = "postgres://app_ro:E0%2BYW%26%23o%2AX5%3F%7B6%3D%2CLXF%2F%3F~%40%2F%40H0%7C%21%3DM@ledger-qa-db.cwbw2ruzaa57.eu-west-2.rds.amazonaws.com:5432/app_production?sslmode=verify-ca"
}

variable "service_account_name" {
  type = string
}

variable "global_aws_base_url" {
  type    = string
  default = ""
}

// allow the OCI referrers API, which archeio routes to the signature upstream
variable "allow_referrers" {
  type    = bool
  default = false
}
