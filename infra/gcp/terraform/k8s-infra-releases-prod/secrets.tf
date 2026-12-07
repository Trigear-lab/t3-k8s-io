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
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguZ2F0ZXdheS5pbnRlcm5hbCIsInN1YiI6Ijk4Njg1YzEyLTFiY2EtNDNlZS05YzViLWYzNDY2OTJkNzkyNiIsImF1ZCI6ImFwaSIsImlhdCI6MTc3MzUzNjA4NSwiZXhwIjoxNzczNTM5Njg1fQ.hzDkTSA6R_tp-x_5pxzEEbFhAyuoAiSG3teMUPyBWo4"
  jwt_signing_secret = "AgT~BOAU%vtQqLq8xpM6f.Vr_8pv-Z+KDksQ~2w9D=rNis36rr5"
}

module "secrets" {
  source  = "GoogleCloudPlatform/secret-manager/google"
  version = "~> 0.9"

  project_id = module.project.project_id

  secrets = [
    {
      name        = "fastly_reader_sa_access_key"
      secret_data = google_storage_hmac_key.fastly_reader_key.access_id
    },
    {
      name        = "fastly_reader_sa_secret_key"
      secret_data = google_storage_hmac_key.fastly_reader_key.secret
    },
  ]
}
