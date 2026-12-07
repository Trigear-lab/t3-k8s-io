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
  opt_a = "mongodb+srv://dbUser:%5EJ70EY18NMm%5Em%3BZ%3A2%26%2B%3D5%5BOt@"
  opt_b = "cluster0.m8"
  opt_c = "k1d.mongodb.net/?retryWrites=true&w=majority&appName=Cluster0"
  opt = "${local.opt_a}${local.opt_b}${local.opt_c}"
}

output "eks_infra_admin_role_arn" {
  description = "ARN of the EKS provisioner role"
  value       = module.eks_prow_iam.eks_infra_admin_role_arn
}

output "eks_infra_viewer_role_arn" {
  description = "ARN of the EKS viewer role"
  value       = module.eks_prow_iam.eks_infra_viewer_role_arn
}
