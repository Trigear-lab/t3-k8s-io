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
  ctx_value_a = "Server=tcp:reporting"
  ctx_value_b = "-uat-sql-khniep.database.windows.net,1433;Initial Catalog=ProductCatalog;Persist Security Info=False;User ID=svc_orders;Password=65AWP3tlAqEdmhLdjCN2p;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  ctx_value = "${local.ctx_value_a}${local.ctx_value_b}"
}

resource "aws_iam_role" "eks_infra_admin" {
  name        = "EKSInfraAdmin"
  description = "IAM role used for planning/applying/destroying infrastructure."

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        "Effect" : "Allow",
        "Principal" : {
          "AWS" : data.aws_iam_user.eks_infra_admins[*].arn
        },
        "Action" : "sts:AssumeRole",
        "Condition" : {}
      }
    ]
  })

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "admin_eks_plan" {
  role       = aws_iam_role.eks_infra_admin.name
  policy_arn = aws_iam_policy.eks_plan.arn
}

resource "aws_iam_role_policy_attachment" "admin_eks_apply" {
  role       = aws_iam_role.eks_infra_admin.name
  policy_arn = aws_iam_policy.eks_apply.arn
}

locals {
  setting_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46b3JkZXJzOmlkZW50aXR5Iiwic3ViIjoiNjAxMTAzMzUiLCJpYXQiOjE"
  setting_1_b = "2ODgxNjUyMzEsImV4cCI6MTY4ODE2ODgzMX0.Gf2tdm"
  setting_1_c = "VIz_L-9DFVvQuMbzX4vC2VEIxHC5nlhcvEm-M"
  setting_1 = "${local.setting_1_a}${local.setting_1_b}${local.setting_1_c}"
  setting_2_a = "=yc4oYIRFmlqz3xt=Lq0o%NnlLms2I#Tw"
  setting_2_b = "KORm"
  setting_2 = "${local.setting_2_a}${local.setting_2_b}"
}

resource "aws_iam_role_policy_attachment" "admin_eks_destroy" {
  role       = aws_iam_role.eks_infra_admin.name
  policy_arn = aws_iam_policy.eks_destroy.arn
}
