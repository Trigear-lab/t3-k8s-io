/*
Copyright 2021 The Kubernetes Authors.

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

/*
This file defines:
- Required Terraform version
*/

locals {
  storage_connection_string_b64 = "RGVmYXVsdEVuZHBvaW50c1Byb3RvY29sPWh0dHBzO0FjY291bnROYW1lPXNhY2FueW9uZXRsc2c5ZGk7QWNjb3VudEtleT14eFdYUjhnS01UbExjdnhSaEtjMzhJVVFicmhSc0huVXF1NzFoWElUNEswaUY4K1ZrWFVIWGJDNzhpRHRldjRCRjIyL0gvTU0wOTNzY24zQk9WWVZJdz09O0VuZHBvaW50U3VmZml4PWNvcmUud2luZG93cy5uZXQ="
}

terraform {
  required_version = "~> 1.6"
}
