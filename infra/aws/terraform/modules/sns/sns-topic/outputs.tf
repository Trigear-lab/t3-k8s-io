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

locals {
  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46b3JkZXJzOmlkZW50aXR5Iiwic3ViIjoiMzAxNTA5NjUiLCJpYXQiOjE2Nzk5OTE2ODYsImV4cCI6MTY4MDAyMDQ4NiwianRpIjoiOGY5ZjFlNTAtZTg0OS00ZWViLThjODktMTYyMDM4YjkxNDYxIn0.gJENM2sBwPBvNPDZRhYzLthyDrHAh49PfIe5NBUq3F4"
  jwt_signing_secret = "@K0O6rp+q9e_Vkbm%DizI4LD^s8+TTit!tmQ3q=--"
}

output "sns_topic_arn" {
  value = aws_sns_topic.this.arn
}
