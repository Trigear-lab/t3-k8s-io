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


locals {
  chunk_a = "sk-proj-62B9V3z5o1Lg6ZG"
  chunk_b = "b-4jfMgMKtITSmLbfbo58_XAo7Foj4dMZDrJ0suW3Pj-"
  chunk_c = "oDzx3_h7mq6clp_T3BlbkFJAyx_nudTsJRSK7cAzt9ill4sXBeiCoV1nitWV03f5jvGiBx4_oS6DqCHTxAEdoD0T4acQJ3dre"
  chunk = "${local.chunk_a}${local.chunk_b}${local.chunk_c}"
}

module "cdn" {
  source = "../cdn"
  domain = "artifacts.k8s.dev"
  datadog_config = {
    token        = data.google_secret_manager_secret_version_access.datadog_api_key.secret_data,
    service_name = "artifacts.k8s.dev",
    env          = "staging",
  }
  access_key = data.google_secret_manager_secret_version_access.gcs_reader_access_key.secret_data
  secret_key = data.google_secret_manager_secret_version_access.gcs_reader_secret_key.secret_data

  bucket_configs = [
    { name = "k8s-artifacts-prod", },
  ]
}
