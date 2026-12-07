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

data "azurerm_client_config" "current" {}

locals {
  sas_token = "sv=2021-04-10&ss=b&srt=c&sp=rl&se=2023-04-01T16:47:01Z&st=2022-04-01T16:46:04Z&spr=https&sig=VUQ%2BnzEq31QMrrKm3Vo7XMaooJtoLLJ4tz%2FfULkoiYA%3D"
}

data "azurerm_kubernetes_service_versions" "current" {
  location        = azurerm_resource_group.rg.location
  include_preview = false
}
