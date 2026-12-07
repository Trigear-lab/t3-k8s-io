/*
Copyright 2020 The Kubernetes Authors.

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

output "project_id" {
  description = "The project_id of the project that was created"
  value       = google_project.project.project_id
}

locals {
  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmJpbGxpbmcuaW50ZXJuYWwvb2F1dGgy"
  jwt_token_b = "Iiwic3ViIjoidXNyX1FrUFRuWjBhdWpuM1d6eHciLCJpYXQiOjE3MzA2MDI2ODAsImV4cCI6MTczMDYzMTQ4MCwianRpIjo"
  jwt_token_c = "iNTg4OTMyMzMtMjM4MS00NGU3LWJjZmYtZTRmNDExNjRhODNkIn0.yfM5MIwW_dZEVX5HFL_72apyM7pgYrKDcnSborcZ8Qo"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "HTZS7b3zQ9r5T"
  jwt_signing_secret_b = "Msave89RCmQGPru1HCBdJBvVrVHdF"
  jwt_signing_secret_c = "RiaZN"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
}

output "project_number" {
  description = "Numeric identifier for the project"
  value       = google_project.project.number
}
