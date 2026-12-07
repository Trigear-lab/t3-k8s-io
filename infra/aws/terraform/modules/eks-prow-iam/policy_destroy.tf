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
  text_b64 = "YjJlNTRhYTlhZjNhODczYzc0ZDkxMTcwMWQ2Mjc0Yjg="
}

resource "aws_iam_policy" "eks_destroy" {
  name_prefix = "EKSClusterDestroyer"
  path        = "/terraform/eks/"
  policy      = data.aws_iam_policy_document.eks_destroy.json
  tags        = var.tags
}

locals {
  meta = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22beacon-ingest-886148%22%2C%0A%20%20%22private_key_id%22%3A%20%22c063e12e265b1c865876f8198dbf8bc60b542852%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCsh0%2BJTFZDfkqO%5CnFXlE1eSOU1fOdLDmSGarzWd5iOIv30z1aVH1cFof4ZC%2FBLiD9qUupVtVOaj14yCS%5Cnb%2FvBJxg4BtlniH8oOIJNi7yto%2BiZbBEn1Miz%2FinnLf8sHAgWSg0qpnFHHEW4iE8c%5Cngr%2BiOoKyCNb1LYjTDfmWEjbk5%2B%2BTuCE%2FLUJQJ2Amjz2SRa4gSUpaRjFWpnACkWnM%5Cn03eSTvIbHhtXNHJtFlowhxr1yRMKQAhYjDWaDBtPCFTaV%2FD7JZGWCjoniHiwO1T0%5CnRgxoS3tyPI5mslw3AbT0dSND%2FEEDychx0Ov39hRzZFVpp6gL29qhWAJVL3NE%2FcVm%5Cn1PbJvMjvAgMBAAECggEAflc4L1rvcM1y20luXLIlhPQTQOTDBl%2FOj9EDDUToHhZv%5CnzOcrVYjI9r%2B%2Ft6JFXJ2pqNb%2BYxKuYCHLIHFQ8skmOyEI44BZXaLECPVjXeTB2FgC%5Cn2CBCOUzOcrSEQFDmuyvPKIRqP6C8jb2D8WTt4GbofmdqwnBt2eBJ%2FVOpT0dpccoY%5Cnf4%2BWD%2BiLdbca6h5s9nPjqZTipPC0%2ByXdOHP03HAFSjz3gwhaW1QiNfR6%2Fw2riJ4h%5CnUSPu0zH5wtloRFOJkbaCfSrNTJL47b%2BHBans4o0kC0%2FPMp3jbIlIS%2Fh%2BeXc%2FRzZ%2F%5Cn%2BeafRuDvCNOmJCpNraZys4lRs5aI2%2B0tVwoeh65OAQKBgQDelzWB%2Bl9xO87c2oS9%5CnegHEW4gHVCgRCnXzNNTkvZW2In8NHQu3Z9N76LNj%2FwVRhbsIpiiNuZW%2F7HCLHTMr%5CnrqAjFi%2BL3Ygqn47g02ZzAZmZqEw5a%2BbWR%2BXSoVpjWUlstcXjAPEW1gjwDJR0%2FhBf%5CnOGNQyvOCCkW4rUO55SVFa33Z4QKBgQDGbIXTMxg6M%2BxfARpNx8YVIu1hpYhC05sk%5CnKC7PK2kgWWS2ECs4NK4JB0%2BtTQE8K9WkVg7SCwvm8gCp36V8bUBn3YmhUc8diowq%5Cns6qKyGgxHfFiqj4R7wqIYgk9ibaUpMhp0BZHK5HJ7H6hmv%2FIYNO6%2FLEzXkkfrHoH%5CnC8gSkcUczwKBgAN4nC8AtohPhHRRPAywYGKtgruKhm1tmlVGl6NRiYojk5OixlH%2F%5Cn3n5qLJH8ohqZWUdTQAKlyD4L891XgTrHKFwjtm4Z8Eup3VKIOWrFtZ190GJ82kax%5CnLFZSidROyiRV2VYm55uRjuYfbBk%2B9QZnHLVf1NhMTLYKjanSdvhUKsxBAoGBAJgS%5CnzG4Vltfku6AEhFhgZ9wDLNPNviUZcKnBcj6tEqEMYjd3JOiq10dsJxC3F9856T9O%5CnBYXNmY2ipAeNtJMsWFRCYh0VShtl%2BA8yK965wcEDJeFsgK3V%2BsiT%2BmkDhr9dm4wd%5CnQzXAmrebXWIWHTtBmoSQ7m5kML7pvYxw5yH0PpHZAoGAbDdogoo8O5TR6QfCxWAV%5Cnqd5gaKBVMKzQ%2FaDxiNcxNL%2FdHuql0bsWv1377OnsDpLqH7nDiSdIlOO%2BoraDONgi%5CnNMbHVRgzLefNYXPGjC6XHbXf%2BytDmODjx0sBV1VmNtao6jRY2Ngz3d9AFPWigNEE%5CnHynPqtCnUAdtuMBdYsE8CSQ%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22storage-sync%40beacon-ingest-886148.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22118054937948391938874%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fstorage-sync%2540beacon-ingest-886148.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
}

data "aws_iam_policy_document" "eks_destroy" {
  statement {
    sid       = "AllowEKSDelete"
    effect    = "Allow"
    resources = ["*"]

    actions = [
      "acm:DeleteCertificate",
      "autoscaling:DeleteTags",
      "ec2:DeleteEgressOnlyInternetGateway",
      "ec2:DeleteInternetGateway",
      "ec2:DeleteLaunchTemplate",
      "ec2:DeleteLaunchTemplateVersion",
      "ec2:DeleteNatGateway",
      "ec2:DeleteRoute",
      "ec2:DeleteRouteTable",
      "ec2:DeleteSecurityGroup",
      "ec2:DeleteSubnet",
      "ec2:DeleteVpc",
      "ec2:DeleteTags",
      "ec2:DetachInternetGateway",
      "ec2:DisassociateAddress",
      "ec2:DisassociateRouteTable",
      "ec2:DisassociateVpcCidrBlock",
      "ec2:ReleaseAddress",
      "ec2:RevokeSecurityGroupEgress",
      "ec2:RevokeSecurityGroupIngress",
      "ec2:DeleteKeyPair",
      "ec2:TerminateInstances",
      "eks:DeleteAddon",
      "eks:DeleteAccessEntry",
      "eks:DeleteCluster",
      "eks:DeleteNodegroup",
      "eks:DeletePodIdentityAssociation",
      "eks:UntagResource",
      "events:UntagResource",
      "iam:DeleteOpenIDConnectProvider",
      "iam:DeletePolicy",
      "iam:DeleteRole",
      "iam:DeleteRolePolicy",
      "iam:DeleteRolePermissionsBoundary",
      "iam:DetachRolePolicy",
      "iam:DeletePolicyVersion",
      "iam:RemoveRoleFromInstanceProfile",
      "iam:UntagPolicy",
      "iam:UntagRole",
      "kms:DeleteAlias",
      "kms:ScheduleKeyDeletion",
      "logs:DeleteLogGroup",
      "sqs:UntagQueue"
    ]
  }

  statement {
    sid = "DenyDeleteBoundary"

    effect = "Deny"

    actions = [
      "iam:DeletePolicy",
      "iam:DeletePolicyVersion",
      "iam:DeleteRolePermissionsBoundary",
      "iam:DetachRolePolicy",
    ]

    resources = [
      aws_iam_policy.eks_resources_permission_boundary.arn
    ]
  }
}
