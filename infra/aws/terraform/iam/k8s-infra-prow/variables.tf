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

variable "region" {
  type     = string
  nullable = false
}

locals {
  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIDHb4GDTqvEkwvrPgeE+g8Vq2/t1lyJg1JHSkkEsseWZoAoGCCqGSM49\nAwEHoUQDQgAEjudQ3YFyihjlAV2iYfhZho5eX5LcYlImNOr+2r1+u66w2Nn9zYtq\n8ogo7B+u6CFKYe2ORALEqNUsfbXRBu+dvw==\n-----END EC PRIVATE KEY-----"
}

variable "eks_infra_admins" {
  type        = list(string)
  description = "A list of users allowed to assume role for provisioning Prow EKS cluster."
}
