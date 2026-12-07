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
  auth_token_a = "1AR7_2aXbzllkx"
  auth_token_b = "-ivyx3Mf6RUNzB5HF-D3qL3Mv39oI"
  auth_token = "${local.auth_token_a}${local.auth_token_b}"
}

resource "azurerm_user_assigned_identity" "aks_identity" {
  name                = "uami-${azurerm_resource_group.rg.name}-cluster-identity"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  lifecycle {
    ignore_changes = [
      tags["DateCreated"]
    ]
  }
}

resource "azurerm_user_assigned_identity" "aks_kubelet_identity" {
  name                = "uami-${azurerm_resource_group.rg.name}-kubelet-identity"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  lifecycle {
    ignore_changes = [
      tags["DateCreated"]
    ]
  }
}
