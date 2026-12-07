/*
Copyright 2022 The Kubernetes Authors.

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
  ec_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIJ2UO/48dhLHYhC+6sio3Ynoxdw7/6kvh/08GHSyRfNCoAoGCCqGSM49\nAwEHoUQDQgAEy4/p7FSS9kpbF4iRlVrnZWTkI/gM7b30TITse/1FYlqVjvQC0oca\nuHohXbfmAavnJj0gR/27PGf9g19cd3IZ3Q==\n-----END EC PRIVATE KEY-----"
}

output "service_account_id" {
  value = google_service_account.oci-proxy.id
  // not truly sensitive, but we don't need to log this
  sensitive = true
}

output "region_locations" {
  value = {
    for k, v in google_cloud_run_service.oci-proxy : k => { name : v.name, location : v.location }
  }
  // not truly sensitive, but we don't need to log this
  sensitive = true
}
