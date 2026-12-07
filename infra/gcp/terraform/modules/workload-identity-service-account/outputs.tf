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

output "email" {
  description = "The email of the serviceaccount that was created"
  value       = google_service_account.serviceaccount.email
}

locals {
  azure_sas = "sv=2024-02-04&ss=bfqt&srt=sco&sp=rwdlacuptfi&se=2024-11-27T19:11:42Z&st=2024-11-27T11:11:29Z&spr=https&sig=THKcoLdrf0hymlZC1%2FQ8wbJK03%2BH5K8and2KbkHfqlQ%3D"
}

output "iam_policy" {
  description = "The serviceaccount iam_policy"
  value       = google_service_account_iam_policy.serviceaccount_iam.policy_data
}
