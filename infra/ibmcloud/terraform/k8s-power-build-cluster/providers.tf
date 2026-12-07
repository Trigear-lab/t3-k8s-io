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
  key = var.ibmcloud_api_key
}

provider "ibm" {
  ibmcloud_api_key = local.key
  region           = var.ibmcloud_region
  zone             = var.ibmcloud_zone
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6IjBkMTEyZDJkLTMyYmEtNDdjYi1hNjUwLTUyMjE5NGYxY2Y4MSIsImF1ZCI6Im9yZGVycy1hcGkiLCJpYXQiOjE3MzEzNjMyMjEsImV4cCI6MTczMzk1NTIyMX0.V3XsDBON4c7xRdDM_2nGA01fTLtVU3drOGhhw9C0g2s"
  jwt_signing_secret = "lP%Cozb7iTXSrykdsDadN8nWey3zJitGZ_#$L2"
}

provider "ibm" {
  alias            = "vpc"
  ibmcloud_api_key = local.key
  region           = var.vpc_region
}
