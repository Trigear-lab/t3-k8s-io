/*
Copyright 2024 The Kubernetes Authors.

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

data "google_secret_manager_secret_version_access" "datadog_api_key" {
  secret  = "datadog_fastly_logs_streaming"
  project = "k8s-infra-releases-prod"
}

locals {
  azure_storage_sas_token_a = "sv=2021-08-06&ss=bft&s"
  azure_storage_sas_token_b = "rt=sco&sp=rwdlacup&se=2022-08-06T05%3A47%3A41Z&st=2022-08-05T21%3A47%3A39Z&spr=https&sig=J%2BieHDB2eDMI%2BpsiU02Oge"
  azure_storage_sas_token_c = "EprQOE%2BvZRAY8Y2%2BfC4KQ%3D"
  azure_storage_sas_token = "${local.azure_storage_sas_token_a}${local.azure_storage_sas_token_b}${local.azure_storage_sas_token_c}"
}

data "google_secret_manager_secret_version_access" "fastly_api_key" {
  secret  = "fastly-api-key"
  project = "k8s-infra-prow"
}
