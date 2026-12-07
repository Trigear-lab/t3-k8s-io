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
  deploy_key = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACBoxHCs%2FQvPhXgoZWd9VpFv7qdxqr38kP5qY8QxzB82AgAAAKBWGGLcVhhi%0A3AAAAAtzc2gtZWQyNTUxOQAAACBoxHCs%2FQvPhXgoZWd9VpFv7qdxqr38kP5qY8QxzB82Ag%0AAAAECzwg3WGfyH11xw3T0S%2BO9gNEDk22iv%2Bt1i1Le%2BrFMXtmjEcKz9C8%2BFeChlZ31WkW%2Fu%0Ap3GqvfyQ%2FmpjxDHMHzYCAAAAF3N2Yy1kZXBsb3lAYnVpbGQtZTM2ZjIxAQIDBAUG%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
}

data "aws_caller_identity" "current" {}

data "aws_availability_zones" "available" {}

data "aws_iam_roles" "sso_admins" {
  name_regex  = "AWSReservedSSO_AdministratorAccess_.*"
  path_prefix = "/aws-reserved/sso.amazonaws.com/"
}

data "aws_iam_role" "eks_infra_admin" {
  name = "EKSInfraAdmin"
}

data "aws_iam_role" "eks_infra_viewer" {
  name = "EKSInfraViewer"
}

data "aws_iam_user" "eks_cluster_viewers" {
  count     = length(var.eks_cluster_viewers)
  user_name = var.eks_cluster_viewers[count.index]
}

data "aws_iam_user" "eks_cluster_admins" {
  count     = length(var.eks_cluster_admins)
  user_name = var.eks_cluster_admins[count.index]
}

data "aws_iam_policy" "eks_resources_permission_boundary" {
  name        = "EKSResourcesPermissionBoundary"
  path_prefix = "/boundary/"
}
