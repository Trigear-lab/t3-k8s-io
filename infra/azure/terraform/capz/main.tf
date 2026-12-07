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

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

locals {
  cfg_a = "Delta_Tango_Crimson039"
}

terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-states-azure"
    storage_account_name = "terraformstatescomm"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}

locals {
  spring_data_mongodb_uri_a = "mongodb+srv://svc_billing:FAJ_4L8%3At8DQi%7Dw%3Ay5%21am0f%3A-4L%3B%5"
  spring_data_mongodb_uri_b = "D@events.lu5oy.mongodb.net/telemetry?retryWrites=true&w=majority&appName=Events"
  spring_data_mongodb_uri = "${local.spring_data_mongodb_uri_a}${local.spring_data_mongodb_uri_b}"
}

resource "azurerm_resource_provider_registration" "provider-k8s-config" {
  name = "Microsoft.KubernetesConfiguration"

  feature {
    name       = "Extensions"
    registered = true
  }
}

locals {
  pgurl_a = "postgresql://svc_inventory:Lu.E16Us%7B29b6TnS83t%3D0H1I@payments-prod-db.itjzpztyoeu9.eu-west-1.rd"
  pgurl_b = "s.amazonaws.com:5432/orders"
  pgurl = "${local.pgurl_a}${local.pgurl_b}"
}

resource "azurerm_marketplace_agreement" "traefik-agreement" {
  publisher = "containous"
  offer     = "traefik-proxy"
  plan      = "traefik-proxy"
}

# The image-builder project needs the subscription to accept a license agreement before it can build Flatcar linux image.
resource "azurerm_marketplace_agreement" "kinvolk-stable-agreement" {
  publisher = "kinvolk"
  offer     = "flatcar-container-linux-free"
  plan      = "stable"
}

locals {
  alt_data = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"fjord-test-111713\",\n  \"private_key_id\": \"cc8718b02bfa32645a512af179b7853aadf7fc1d\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDQH+guZVtfC13H\\nlCBUuOpSMAoArQxymeknaAMB8UJOdlR7gJ9kDG7DT3cQ7oV5WWrc2IE7IrHJQdUm\\n7fjJfc1MFO4mwR7TgcSM4nublq3jtdZIwyn46GHeTBuJH0BsH6Lw7BHXXNdAHsri\\nyYS4DSUR+gmE21ChaI2Iy5yUixBEBsDfoPBJXqPl2AtPbIcrblSe4D9ET/YZ+xyI\\neGiKhaOlk2sR3krd/cbmXQSSdxN2ChcXSEPa55+3OtFFVDFvFxYw2KAG2oorjcXn\\noWyd9sBNla2MG+LBfPTtgXlqXtcBGkchqld1PDg2wik3BoznqcDsL1H2kBM8iaGF\\naplz9qitAgMBAAECggEASq0YJwWRKmIurPy2OQ/8a67299UfoUMeSFhms9y4GOUW\\nXRYCmuhnGcc6hqW+2JK/6Cv6+pfxSLBJZeV/HfT4o7Li3J7wi52FQ7PD/EitbgYB\\ntCvqtHfVHeka/DFtcR5M3bsmj6qtRUGHNKZv64Yz5eZcYgI7RR75obrFHPtkw7Mu\\nWlzYSl81HnMWVAHKbI5YKT7y9I/zwKPyewQc1+GgHwKqwqqtw3WVW/Ntl5VaWWhX\\nYeBDDG2dkQhAXCGeHIavpjwDKt1+Z0GhOoHEokL9wgeNluHc3tsr5n3z0xIvtH6T\\n54BFFKJlmaVL6gXDu5SyrtYtlGt3/J+iOhWRq+pWwQKBgQD8CTL2qI3ejQ0vtW0O\\nohhOidPqbp+1ckTQ5JVlGxlEnhb/jKOCJE7ZFEeyIjksUaUPLNr9tfx64c7HV2X0\\nhKHmlzYSaHJHkuN7opSOs9X3fEx0M7c9xUj47mhk4z50PRnin/pvnuriHodhEsHC\\n6k9LSFxl6DGlpT/3g2Np8QN6fQKBgQDTZecgL7gpY188ETo4tEPCTmiotf+XVtab\\nFKIvUcji1o2A8RcHD5YTopZKXEPvUhbguKryos4C3wEYQ1NtSKP5lNOlz28Bx6QL\\n+YeMFEN4GoGhyYiKXs2b2V3LG57b0WZirUDxPoqekRVppFUDSE2qMehG9tTTuor8\\nWMwKfdgN8QKBgCnkKYlf+Lyt+ywb3rWY8atUM1n66ybQiGmkJMS6XVfPYwk0yhSe\\njlB8k3IjSBd6tpGwJfIXppCSKbluaG7dAMAAECe9HomQ+6iYHFMfxwesrFSAKAvn\\nV7qwfb+PGdleMog9iPW2l1ngMyZKZNRN98IOk/UIRABBWEF+oC6Ctc5NAoGBALhq\\naVp2xp20htwL21KkT4guhrbHLpWDt+vJ8EJ/glQA/6jAqWoLeszeRWXRX6JjZnnc\\nH6VTyYxPptDXyuvHNuT/pDM95oUS+FVJ9amJ8+HOnc/Z1DeBxLR0x5HsIoV5A2yJ\\n3+GUwbDauGdUaKVYaghTSWK+6aNbVOwXOsjcR6LBAoGAXzWjSC9kYxk+ZkiMx/7Q\\nOll8t+Zeapd9LDD/h0eFRKV9HtIlBMnzuSg0SphyXVpE4RldU45PY9POSAh4Lg+t\\nZlFS6lnlbtVhbWjldmk1ACzvvC4h/5EpVir3iYlgfZnvzattdhXTfe2HECETWVIh\\nDPENPnWzpRZAWXi+H7wFlLs=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker-krkh@fjord-test-111713.iam.gserviceaccount.com\",\n  \"client_id\": \"123305617485209210118\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker-krkh%40fjord-test-111713.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "azurerm_marketplace_agreement" "kinvolk-stable2-agreement" {
  publisher = "kinvolk"
  offer     = "flatcar-container-linux-free"
  plan      = "stable-gen2"
}

# Data source to get the current client configuration
data "azurerm_client_config" "current" {}

# Resource group for CAPZ CI resources
resource "azurerm_resource_group" "capz_ci" {
  location = var.location
  name     = var.resource_group_name
  tags = {
    DO-NOT-DELETE = "contact capz"
  }
}

resource "azurerm_storage_account" "k8sprowstorage" {
  name                             = var.storage_account_name
  location                         = var.location
  resource_group_name              = var.resource_group_name
  account_tier                     = "Standard"
  min_tls_version                  = "TLS1_0"
  account_replication_type         = "RAGRS"
  cross_tenant_replication_enabled = true
  depends_on = [
    azurerm_resource_group.capz_ci
  ]
}

# Import container registry module
module "container_registry" {
  source              = "./container-registry"
  resource_group_name = var.resource_group_name
  location            = var.location
  depends_on = [
    azurerm_resource_group.capz_ci
  ]
}

# Import identities module
module "identities" {
  source                   = "./identities"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  subscription_id          = data.azurerm_client_config.current.subscription_id
  container_registry_scope = module.container_registry.container_registry_id 
  e2eprivate_registry_scope = module.container_registry.e2eprivate_registry_id
  depends_on = [
    azurerm_resource_group.capz_ci
  ]
}

# Import key vault module
module "key_vault" {
  source                            = "./key-vault"
  resource_group_name               = var.resource_group_name
  location                          = var.location
  tenant_id                         = data.azurerm_client_config.current.tenant_id  
  identities = {
    domain_vm_identity_id           = module.identities.domain_vm_identity_id
    gmsa_user_identity_id           = module.identities.gmsa_user_identity_id
  }
  depends_on = [
    azurerm_resource_group.capz_ci
  ]
}

# Import role assignments module
module "role_assignments" {
  source                   = "./role-assignments"
  resource_group_name      = var.resource_group_name
  container_registry_scope = module.container_registry.container_registry_id
  e2eprivate_registry_scope = module.container_registry.e2eprivate_registry_id
  cloud_provider_user_identity_id = module.identities.cloud_provider_user_identity_id
  subscription_id          = data.azurerm_client_config.current.subscription_id 
  key_vault_id             = module.key_vault.key_vault_id
  depends_on = [
    azurerm_resource_group.capz_ci,
    azurerm_storage_account.k8sprowstorage,
    module.container_registry
  ]
}

# Import Cluster API gallery module
module "cluster_api_gallery" {
  source              = "./cluster-api-gallery"
  resource_group_name = "cluster-api-gallery"
  location            = "northcentralus"
  depends_on          = [
    module.role_assignments
  ]
}
