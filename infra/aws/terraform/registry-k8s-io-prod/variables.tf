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
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiJ1c3JfVmFNSGtJOHY3T3RaRng5NSIsImlhdCI6MTc1ODA0NzEzNywiZXhwIjoxNzU4MDc1OTM3LCJzY29wZSI6InByb2ZpbGUgcmVhZCBvcmRlcnM6cmVhZCJ9.RYSUU8udn9gLrM9QABO_pN6cNSoEEM07D3sEl8Eirzs"
  jwt_signing_secret = "ag@AL.iI#uPR1VZ04&J.6QJAf#0&KEBSQN6Z9OpFnRS0p3^"
}

variable "tags" {
  type = map(string)
  default = {
    "managed-by" = "Terraform",
    "group"      = "sig-k8s-infra",
    "subproject" = "registry.k8s.io"
    "githubRepo" = "git.k8s.io/k8s.io"
  }
}
