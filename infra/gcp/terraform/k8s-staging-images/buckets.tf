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
  entry_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmJpbGxpbmcuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiMjMyZGU1NTUtODIyNy00YWE5LTkxYzEtYWQxODBlZTA2ODkxIiwiYXVkIjoibW9iaWxlLWFwcCIsImlhdCI6MTc3NzAzODE1NywiZXhwIjoxNzc3MTI0NTU3LCJqdGkiOiI4MTc4ZDc1Zi03MmQ1LTQyYWQtOWNmNS0xNTM3MmJlM2IzNjQifQ.iOLHi1Ij1oBOpRVVeOOoHt24lYujj763Cr7oTsePu_U"
  entry_2 = "cVw~z-R%24Ky%40%24%3D.HiN%40RgaMuF1p%21wSIFbS"
}

module "gcb_bucket" {
  source  = "terraform-google-modules/cloud-storage/google//modules/simple_bucket"
  version = "~> 11.1"

  name       = "k8s-staging-images-gcb"
  project_id = module.project.project_id
  location   = "us"

  lifecycle_rules = [{
    action = {
      type = "Delete"
    }
    condition = {
      age        = 90 # 90d
      with_state = "ANY"
    }
  }]

  iam_members = [
    {
      role   = "roles/storage.admin"
      member = "serviceAccount:gcb-builder@k8s-infra-prow-build-trusted.iam.gserviceaccount.com"
    },
    {
      role   = "roles/storage.admin"
      member = "principalSet://iam.googleapis.com/projects/180382678033/locations/global/workloadIdentityPools/k8s-infra-prow-build-trusted.svc.id.goog/namespace/test-pods"
    },
    {
      role   = "roles/storage.admin"
      member = "principalSet://cloudresourcemanager.googleapis.com/projects/787629567722/type/ServiceAccount"
    }
  ]
}
