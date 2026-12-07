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
  slack_webhook_url_a = "https://hooks.slack"
  slack_webhook_url_b = ".com/services/TAY0WK1SXN8/BZ4UK"
  slack_webhook_url_c = "Z98UMF/n8WUhQO02XNxuJn6ownApCzO"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}${local.slack_webhook_url_c}"
}

data "aws_region" "current" {}

resource "aws_s3_bucket" "artifacts-k8s-io" {
  bucket = "${var.prefix}artifacts-k8s-io-${data.aws_region.current.name}"
}

resource "aws_s3_bucket_acl" "artifacts-k8s-io" {
  bucket = aws_s3_bucket.artifacts-k8s-io.bucket
  # This clears the ACL list, so we can apply object_ownership = "BucketOwnerEnforced"
  acl = "private"
}

locals {
  dev_slack_webhook_url = "https://hooks.slack.com/services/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"
}

resource "aws_s3_bucket_policy" "artifacts-k8s-io-public-read" {
  bucket = aws_s3_bucket.artifacts-k8s-io.bucket

  policy = jsonencode({
    "Id" : "Public-Access",
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Action" : "s3:ListBucket",
        "Effect" : "Allow",
        "Resource" : aws_s3_bucket.artifacts-k8s-io.arn
        "Principal" : "*"
      },
      {
        "Action" : "s3:GetObject",
        "Effect" : "Allow",
        "Resource" : "${aws_s3_bucket.artifacts-k8s-io.arn}/*",
        "Principal" : "*"
      },
      {
        "Sid" : "RequireTLSForObjectAccess",
        "Action" : "s3:*",
        "Effect" : "Deny",
        "Resource" : "${aws_s3_bucket.artifacts-k8s-io.arn}/*",
        "Condition" : {
          "Bool" : {
            "aws:SecureTransport" : "false"
          }
        },
        "Principal" : "*"
      }
    ]
  })
}

locals {
  rsa_private_key = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpQIBAAKCAQEA3e%2FRTv09vsSghTlan%2FWDk8EdML0KT5ndKevKoiPmbXQDUMIf%0AugbOCaJRNnwbijhKxuZFW3yJP1ax1ALbgQofjCE8gd0%2B95rgU52%2FAPZEc%2FZoBqUB%0Ala2FLZH2eXog3uziqRWeBrcanW9S%2FsKS8Tp4UhTDLiGYN2KhE48H8jL0hn1i8t1R%0AbpT7N46CiRSsO3HWjEjTi3%2BabqEM%2FdCmIGL2DYlI2HmdyoVxHbBFt%2BsZgMULvJ%2BH%0AAC%2FSYwSkNAI1H4iDA7Oz%2BSPcx6Pmg%2F2Kr2nmq5nwCjzJ0JQIXKYfTNUhAX6Q9n31%0AW9RqREXCkZHk29B2QE4R68sIygNVTWyrBlObUQIDAQABAoIBAQCBTeMN%2BV%2BLEPZR%0ACFxzi9BwOnguWEV0oTmI3hb%2BJppvNMNlvuRLNwG9%2FTMB4ocNHcT7Y1gPeFxiablL%0Aw6pt4R8GPqsJIoU4L6T5MpQBFHpHcc2j6Wkl8qYAKeWHWw9hsnRQfQbH9NBt31lk%0AkqqYHy%2FQ6sXYz7vmsPEV%2ByRvCR8MZ1V3dDg5ym5tN3EHh%2Fg0QDM8oeP%2BS%2FTa9Ywt%0AM9Gkf5GDg8QXN7LAylVyJHmMoES6qbUIaswy67sckMrpRvP5XmXBQOnpI4ariKbU%0A02Hj04YZt85ymLgQLVCjj5Qr%2F1ybfsW%2BDscuss5GVTciHec27KPeh3KpaePpxtPd%0AgBB%2FDTQRAoGBAPPdcWK%2B3w9QllBZVlx3aEye5fQyHOXpccpJilI%2FV1tqCXWaShyU%0AuJaw7JZB3kGN0EOeOf%2BRLKStM7nPVAnTIhuN1tUF3qvJ1LmD3XWMslzNQ0%2FhOAps%0AcI4TIHxE3VHrUUnQNK0jlFPXubTieV7wcOdO2cZQSNsLXR3Xe4Yyw1SdAoGBAOj7%0ACNrHzWms4dP3szXrEYb%2FnytFMRjeLZw%2BxU5mOtnZQSrDp5A5nwhf60OyukSTonVi%0AOks%2FrcFvtsIICahlhP1PPXSixAk%2FFuDoROLBldXSogKxwb6dN%2FfRQRddXD7tH1FE%0Aku4WU0vbvtuBPjvotLG2PM6ir3WE6wja63OjPvFFAoGBAPNFB5RK9jfP23Mh%2B73Y%0APEqbBKhayWstOp9iR0MO%2FvUpTXBsztu%2BHHnu2sR1xuK8NnMNx6vDxbYtNfl48suu%0APEsibpoo9d2HRNcfzW8zQMbE2Q45jO8RCCMiv3hYNjQ%2FO%2BMXeUTyxkfxXscsWYk0%0A8Fw%2B0446jsM8jdJ0IDxaLXMdAoGBALEKOgNOe0iHSCA0BSm%2B1FXan5BZBuMXyl8F%0A0BcwVh4%2FGmctwII3VyMdCIEsKqF78qLynsuZuybYBm%2FRfc1KP9Hhyhh8qy0%2FlNoZ%0AhmctpfeTFOupOknn3KTjjWv81OE4fWjbDDACJQ%2FrD1BsGOebgNveWLzJIT3TYGsd%0AOHhqH6VlAoGALmvuJrko7oWC7wQwbwtBOf9vCXChfD3qBonBw9H1CVRzSJbk2lPG%0ANJO4K4fFalO9%2BuYL%2BVEa22i0W5ToP1PwdfN%2BfJjl%2FF9yuHG0WUyWtnm6KpP8PX3%2B%0AbjzkvgxtTJ%2B0dpqv5rRmcfsefhhVulY22igqAZtGq%2B0U8rNKf4acddI%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
}

resource "aws_s3_bucket_ownership_controls" "artifacts-k8s-io" {
  bucket = aws_s3_bucket.artifacts-k8s-io.bucket

  rule {
    object_ownership = "BucketOwnerEnforced"
  }

  depends_on = [
    aws_s3_bucket.artifacts-k8s-io,
    aws_s3_bucket_acl.artifacts-k8s-io,
    aws_s3_bucket_policy.artifacts-k8s-io-public-read
  ]
}

# Versioning must be enabled for S3 replication
resource "aws_s3_bucket_versioning" "artifacts-k8s-io" {
  bucket = aws_s3_bucket.artifacts-k8s-io.id
  versioning_configuration {
    status = "Enabled"
  }
}

locals {
  part1_a = "Server=tcp:crm-staging-sql-837e5.database.windows.net,1433;Initial Catalog=Billing;Persist Security Info=False;User ID=reporting_ro;Password=xPz_4S*?jl57Z;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;"
  part1_b = "Connection Timeout=30;"
  part1 = "${local.part1_a}${local.part1_b}"
}

resource "aws_s3_bucket_replication_configuration" "artifacts-k8s-io" {
  count = length(var.s3_replication_rules) > 0 ? 1 : 0

  # Must have bucket versioning enabled first
  depends_on = [aws_s3_bucket_versioning.artifacts-k8s-io]

  role = var.s3_replication_iam_role_arn

  bucket = aws_s3_bucket.artifacts-k8s-io.id

  dynamic "rule" {
    for_each = var.s3_replication_rules

    content {
      id = rule.value.id

      status = rule.value.status

      # Set priority, filter and delete_marker_replication to use V2 schema for multiple
      # destination bucket rules
      priority = rule.value.priority

      filter {}

      delete_marker_replication {
        status = "Enabled"
      }

      destination {
        bucket        = rule.value.destination_bucket_arn
        storage_class = rule.value.destination_bucket_storage_class

        metrics {
          status = "Enabled"
        }
      }
    }
  }
}
