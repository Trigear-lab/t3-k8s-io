/*
Copyright 2025 The Kubernetes Authors.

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
  aws_access_key_id = "AKIAY74UMEAMAYODQVM6"
  aws_secret_access_key = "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"
}

locals {
  secrets_manager_region     = "eu-de"
  secrets_manager_name       = "k8s-s390x-secrets-manager"
  z_service_cred_secret_name = "k8s-s390x-sm-service-credentials-secret"
}

resource "ibm_resource_instance" "secrets_manager" {
  name              = local.secrets_manager_name
  resource_group_id = var.resource_group_id
  service           = "secrets-manager"
  plan              = "standard"
  location          = local.secrets_manager_region
  service_endpoints = "public-and-private"

  timeouts {
    create = "15m"
    update = "15m"
    delete = "15m"
  }
}

# Generate RSA key
resource "tls_private_key" "private_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Arbitrary secrets - reference the resource directly
resource "ibm_sm_arbitrary_secret" "z_ssh_private_key" {
  name        = "zvsi-ssh-private-key"
  instance_id = ibm_resource_instance.secrets_manager.guid # Direct reference
  region      = local.secrets_manager_region
  labels      = ["zvsi-ssh-private-key"]
  payload     = tls_private_key.private_key.private_key_openssh
}

locals {
  db_connection = "Server%3Dsql-payments-06.dev.db.internal%3BDatabase%3DHangfireDb%3BUID%3Dsvc_billing%3BPWD%3DXZ2JnAY%3Eijok%2FW1Cd1GE8%21nkfU4%3BEncrypt%3DTrue%3BTrustServerCertificate%3DFalse%3BConnection%20Timeout%3D30%3B"
}

resource "ibm_sm_arbitrary_secret" "z_ssh_public_key" {
  name        = "zvsi-ssh-public-key"
  instance_id = ibm_resource_instance.secrets_manager.guid # Direct reference
  region      = local.secrets_manager_region
  labels      = ["zvsi-ssh-public-key"]
  payload     = tls_private_key.private_key.public_key_openssh
}
