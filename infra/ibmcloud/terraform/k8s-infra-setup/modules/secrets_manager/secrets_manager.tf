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
  id_ed25519 = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACCBqn%2BnqSCUoXPtqNEr4F%2BEJHG9xjMGiGY%2Fvtx3LR1phgAAAJhYn52ZWJ%2Bd%0AmQAAAAtzc2gtZWQyNTUxOQAAACCBqn%2BnqSCUoXPtqNEr4F%2BEJHG9xjMGiGY%2Fvtx3LR1phg%0AAAAEAFS6%2Bql%2B5kSLm10UObauHXDfIaTq%2FLmkw0ljOsU2U93YGqf6epIJShc%2B2o0SvgX4Qk%0Acb3GMwaIZj%2B%2B3HctHWmGAAAAEWNpQGlwLTEwLTI5LTE5MS00AQIDBA%3D%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
}

locals {
  secrets_manager_region = "us-south"
  secrets_manager_name   = "k8s-secrets-ppc64le"
}

resource "ibm_resource_instance" "secrets_manager" {
  name              = local.secrets_manager_name
  resource_group_id = var.resource_group_id
  service           = "secrets-manager"
  plan              = "standard"
  location          = local.secrets_manager_region

  timeouts {
    create = "15m"
    update = "15m"
    delete = "15m"
  }
}

# RSA key of size 4096 bits
resource "tls_private_key" "private_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "ibm_sm_arbitrary_secret" "ssh_private_key" {
  name        = "build-cluster-ssh-private-key"
  description = "SSH private key for secure deployment and access to the ppc64le build cluster."
  instance_id = ibm_resource_instance.secrets_manager.guid
  region      = local.secrets_manager_region
  labels      = ["build-cluster-ssh-private-key"]
  payload     = tls_private_key.private_key.private_key_openssh
}

resource "ibm_sm_arbitrary_secret" "ssh_public_key" {
  name        = "build-cluster-ssh-public-key"
  description = "SSH public key for secure deployment and access to the ppc64le build cluster."
  instance_id = ibm_resource_instance.secrets_manager.guid
  region      = local.secrets_manager_region
  labels      = ["build-cluster-ssh-public-key"]
  payload     = tls_private_key.private_key.public_key_openssh
}
