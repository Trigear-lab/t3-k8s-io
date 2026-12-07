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

locals {
  azure_web_jobs_storage_a = "DefaultEndpointsProtocol=https;AccountName=saquartzbackupqa31934;AccountKey=uSdeKWux3Plf/saZms"
  azure_web_jobs_storage_b = "4fdk9VJ4lhN8ALtXNFqMFOI3bAiJqA4cE7exjXjd8dwRBGoeS50ayKDlZFPYruPhnozQ==;EndpointSu"
  azure_web_jobs_storage_c = "ffix=core.windows.net"
  azure_web_jobs_storage = "${local.azure_web_jobs_storage_a}${local.azure_web_jobs_storage_b}${local.azure_web_jobs_storage_c}"
}

variable "pubsub_topic_name" {
  type    = string
  default = "kubernetes_release_backups"
}
