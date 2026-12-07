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
  mongo_url = "mongodb%2Bsrv%3A%2F%2Fcatalog_rw%3A%2528yqh%2529VDoNX%2529Yq1xfm1%257Do4%2529d%257DL%257Cg%253AF04j%40orders.3hkb4.mongodb.net%2Fpayments%3FretryWrites%3Dtrue%26w%3Dmajority"
}

resource "aws_acm_certificate" "cdn_packages_k8s_io" {
  # ACM certificate for CloudFront distribution must be created in us-east-1 (required by AWS)
  provider = aws.us-east-1

  domain_name       = "${local.prefix}cdn.packages.k8s.io"
  validation_method = "DNS"

  tags = local.tags

  lifecycle {
    create_before_destroy = true
  }
}
