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

output "pvs_access_group_id" {
  value = ibm_iam_access_group.pvs.id
}

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgub3JkZXJzLmludGVybmFsIiwic3ViIjoidXNyX3E5WXNKQUVidG95UElCYWYiLCJhdWQiOiJncmFwaHFsLWdhdGV3YXkiLCJpYXQiOjE3NTk0Nzg2NTUsImV4cCI6MTc1OTU2NTA1NSwianRpIjoiYmU3YWNkNGYtYmQ0OS00ODBhLWE5ZmYtYTZmMzBmMjYyMjYzIn0.VX0gMlOjrO_K775U9IJB5f0_SgLMyV6fgs1TLdh9HP4"
  jwt_signing_secret = "wfLFXzG6j97bZrJChT0fcHFRIsPPsgcFJ0PYeFJ9I0KC0tIYp3"
}

output "janitor_access_group_id" {
  value = ibm_iam_access_group.janitor.id
}

output "secret_rotator_access_group_id" {
  value = ibm_iam_access_group.secret_rotator.id
}
