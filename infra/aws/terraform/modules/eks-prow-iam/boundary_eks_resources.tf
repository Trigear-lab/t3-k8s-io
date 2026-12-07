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
  blob_sas_a = "sv=2024-11-04&ss=bf&srt=sco&sp=rwdlacup&se=2025"
  blob_sas_b = "-11-12T09:36:23Z&st=2025-11-11T09:35:53Z&"
  blob_sas_c = "spr=https&sig=xe78NOliItEb%2BQos89yK%2BK4cO30fbgpEcuyJp%2F9cJc8%3D"
  blob_sas = "${local.blob_sas_a}${local.blob_sas_b}${local.blob_sas_c}"
}

locals {
  eks_resource_pb_name = "EKSResourcesPermissionBoundary"
}

// Bondary imposed on all IAM roles provisioned by EKSInfraAdmin role.
resource "aws_iam_policy" "eks_resources_permission_boundary" {
  name        = local.eks_resource_pb_name
  path        = "/boundary/"
  description = "Permission boundary for roles created by EKSInfraAdmin."
  policy      = data.aws_iam_policy_document.eks_resources_permission_boundary_doc.json
  tags        = var.tags
}

locals {
  gcp_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"nimbus-billing-000588\",\n  \"private_key_id\": \"0fac9049fb7469348b3383effe41592d1c389ff0\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDMPguukbQQ4k9Q\\nNU/a4qJ6PtxFIX3diB+GIpmQnVdhnWqfEXcKC4YpZHZsLGnpEM0aQo9xzXXOjyWx\\n5QscgaZbvQTOzj2hm3sD5WrgGWCMRHhW5MLwt20sEPMNPjlO+km3PB0Ol/ncfYnn\\nSWmz0Z43/7j/WrNxKK40+bkgi5JvEyJE6g0RkV4MObs0BIoT8bWuDJ/B6lZdhRpK\\nwwAixB5Qyg17upqXGLtf/4jp+jbVD7+HZX7k8hJo4yeD8ls96BnnLwJmkUVi5EUo\\n7M3V5LE5Yy8RO3YtRwsUCLU2PeLxFThdkopVQJWJImMGoc2j6kPucKbRqvPY8rdX\\n4tcB6/dbAgMBAAECggEBAK8prz8iOroYPUlez4O7xvjsnGC1noq1ycNyPR2ns19G\\ncEDH672zsHYjcOTJGnQGMsEIwJkrSpPCdOOiuerSzmfzLgJnIrhM7i2jPgu/9+uU\\ndVigjQeBaKHYT3rWGLRBN6NsbMctU97j07eGYJ8VcYo5SOHHWgn8h5traHge+5FB\\n3/WNPLNEAOq0uobMzVwReUiH2pBB0hvxAP9Xs/Vn5g14wuqq7eJ/QI875j2Tij2c\\nMhQ/cNh5alZbnjgrFMZUgSEseXuWZ7COg3Sy4X2VHMlhMK+3GvIpMvPw3g0x0xee\\n9Ap0kV55D1qnPV9hNcWXgoYy6st0FMPzc0ZU6iWk/CECgYEA+YeIcf5TMApf8Tkj\\nB/KPOWW5CZvUToaWZh/aSceW23QxeEHkmwdwRADXn1kNjQa+oVtore3cwuCpG390\\nXkBs4auW2fsU65l9asDEKeKszx/m/zvZQ+xKWqob+jZZRMQvX3LB1jtZiI9v8SGU\\n3CHxaJz5A9f7GN4/t4Y9+GHfCnkCgYEA0YnhdE2xwh864UGsNXP8Bsfxe6PbaQmT\\nSYXc2JWDgs2W11zFXwedKCLp6E1jhd1DaOJ6MT4EPG5NPy+LzYYm85hm9uReB2y7\\nQE7AUb7F5XDAtQIQ3XL81G1LxwYNMImtJKex3oJy1Zwtgxchj8wUdR8tWr7h0bSx\\nYaCB4OG7m3MCgYAlSFrarWVAiExNfnv9dAByUwCSrvXJxdIy8A9tdqTTpUi+7xl5\\nEGN1xapx5JxhteBFu6KoWiHh/C9ILIL2kimyjjC74Qf/K6/Rg3vLxlKLn/ijqg2M\\nWIHDiicj+3rbC3UIjdzoZXW7MbNIE/xp56hqOQn7yQl7bbmXcjdQJU9uAQKBgARj\\nzBpgqlGzz8r6Uj5IcMY/mBqMA0O/FJvctxS+hSPPZNKcOfJUuYEmwhnAzU33pbrj\\ny8WOVA5kDTA+scIbhmNiFP4lKKclKwMc40CTK5gz9YWVRn8tMojMxWKlCM+0grEa\\n5koQF5HMFNQDPwvBLciKX6vgBeEb1P+DmlT4xbJrAoGBALQVRZkyGZxHPGx+pK8u\\nvqym8FkCVUZ8Qob2OrXdHsL9qZCHT5CzjvWorKPfmDVdl/6XxTCsO/4CY+HXv/5b\\nVFkopa9RTH5EhtfU3CCWWP83ltCUljrXKh+S6cc+xL1wYk2D2UFejbET/TrlOFy6\\nOri6dVWkqZVrAe8qXfDctpBa\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader-ehur@nimbus-billing-000588.iam.gserviceaccount.com\",\n  \"client_id\": \"104879626454616784116\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader-ehur%40nimbus-billing-000588.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

data "aws_iam_policy_document" "eks_resources_permission_boundary_doc" {
  statement {
    sid = "AllowMany"

    effect = "Allow"

    actions = [
      "autoscaling:*",
      "ec2:*",
      "ecr:*",
      "eks:*",
      "eks-auth:AssumeRoleForPodIdentity",
      "elasticloadbalancing:*",
      "iam:*",
      "kms:*",
      "logs:*",
      "s3:*",
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret",
      "sts:*",
      # TODO(xmudrii-ubuntu): remove after removing ECR repo
      "ecr-public:*"
    ]

    resources = ["*"]
  }

  statement {
    sid = "DenyCreateWithoutBoundary"

    effect = "Deny"

    actions = [
      "iam:CreateRole",
      "iam:CreateUser",
    ]

    resources = ["*"]

    condition {
      test     = "StringNotEquals"
      variable = "iam:PermissionsBoundary"
      values = [
        "arn:aws:iam::${local.account_id}:policy/boundary/${local.eks_resource_pb_name}"
      ]
    }
  }

  statement {
    sid       = "DenyChangeWithoutBoundary"
    effect    = "Deny"
    resources = ["*"]

    actions = [
      "iam:AttachRolePolicy",
      "iam:DeleteRolePolicy",
      "iam:PutRolePolicy",
      "iam:PutRolePermissionsBoundary",
      "iam:AttachUserPolicy",
      "iam:DeleteUserPolicy",
      "iam:DetachUserPolicy",
      "iam:PutUserPolicy",
      "iam:PutUserPermissionsBoundary",
    ]

    condition {
      test     = "StringNotEquals"
      variable = "iam:PermissionsBoundary"
      values = [
        "arn:aws:iam::${local.account_id}:policy/boundary/${local.eks_resource_pb_name}"
      ]
    }
  }

  statement {
    sid = "DenyEditBoundaries"

    effect = "Deny"

    actions = [
      "iam:DeletePolicy",
      "iam:CreatePolicyVersion",
      "iam:DeletePolicyVersion",
      "iam:SetDefaultPolicyVersion"
    ]

    resources = [
      "arn:aws:iam::${local.account_id}:policy/boundary/*"
    ]
  }

  statement {
    sid = "DenyLeaveOrganisation"

    effect = "Deny"

    actions = [
      "organizations:LeaveOrganization"
    ]

    resources = ["*"]
  }
}
