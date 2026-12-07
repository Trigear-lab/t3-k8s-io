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
  dev_ref = "sv=2021-12-02&ss=b&srt=sco&sp=rl&se=2022-01-30T20:51:38Z&st=2022-01-23T20:51:29Z&spr=https&sig=PS8SnHhzgUa%2FHTy2IZw7kQ4aWZR4bukYeCOQ5kzfxII%3D"
}

data "google_secret_manager_secret_version_access" "fastly_api_key" {
  secret  = "fastly-api-key"
  project = "k8s-infra-prow"
}
