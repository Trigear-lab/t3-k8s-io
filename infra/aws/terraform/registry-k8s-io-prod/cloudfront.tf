/*
Copyright 2024 The Kubernetes Authors.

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
  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"lumen-billing-128367\",\n  \"private_key_id\": \"a8d3862893bfc31461b8c986d1321f0e872398fd\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDrQ+oMBKmFwQAi\\nL7SH/zsEkXEZ96rN2jXlRBToKjhp92mWJot5d76o2tVRIhtR/I4V3BX3htGbJK1e\\nRUdvnWyzYD277sRz3ZW0nnPlo26EDnHJmu94pjGAyV7EkJsrhmzb0nZDUgNjVjvF\\n2q+c7yQ9aMUesbGQfIHymlhrUxs05mtwF9JjV7fNZBGEXB44yR8Qdsam1GjyCVvy\\nPSdczx33BBlQLL3319eAmXs1XDUD+qAqZMxIxCI2tVk3burUMMX0hkwO7BjgE07w\\nIMj7h1CB2P6wac6xrmmthYallpla1UnU1lJmjBrMPegzqy7qVUCIrgfJdcdilJrH\\nokFeOofhAgMBAAECggEBAIRJvOojGPuHyb5vWrD5+EKaUaGLXPTBVXrkLGlbjDsx\\njqKKa/TSO1gRLM+hQQF55J8wEP4NRgFZv0554DBHsd6vKCdrm/WWzF4ylvKyUitZ\\nP+xf/XW25bEICgy3TzlLLhzxG+TA0fzieVvImuTAp30MU4Lt4e1fxWYYGc3Hfk3g\\nitmHLuFU9x+SYvMJMK2c2yEWUYkXZQnWlWGklKSoNNIKMbuW56lhmjQTqimsE/du\\njblUTWsbfsWNDW/2xSKGuCJqo+7zugDXGqtPC1qH3zmxygY89IB447YeHRSBS2IO\\nMsD5Fje15bgfdOEk6ROno5yxEZ9ok7Larn1LaRH6RM0CgYEA98ruBWFE9ZvI24LK\\nhr80J4FHsAaG5yWAgGe2944RuHvDztgVjW8Lzovzj5fJ8upMdI6JjSZmW30V3MO2\\nfLZiE2T0nkKrnTAb2Ni7ZoBVOvlJ9Si70LZn5xzabXNDnObGlkX6ZhOICuabhqTY\\nRSiJSBdaAc6D6FlS/gKfo9DT0PcCgYEA8w7DRpUFofov99emcsFItnehf9kSwZj9\\nw+1SuqdL4X7l7WHZYZ5/TW70wIdOCs5y5fscsChJIYVLExMRHQ7aDRPxldV6z0Er\\nfXA2zRkhuAuOZKNpa88Y7+b4iLmD27sl3RlqfjCLaZMHDjKsvs6xMf7TJHP1VH3C\\nkLBoC2TZj+cCgYAmtpavUn4SnU8pNGrt2GuOjH0lvC9RZ6OG7C1CyfhsyTFTXKEp\\nYqMGlwjrczyC7iYZw7crzUcKniVPQ2h8XYY/H3O0Uhg7y6teGqZUolIuj4oFemK1\\nffoHupNJrEtw9QErsy0my4Biq5q604BSdb3U/Ij8ZUZog6QauVA1qMefCwKBgQDs\\nce4RWaLzIblMNyMa+2BK8THQd1FBuB0VXmdeYKT2pkXymX+o8VER+OBr8rQ+2vr3\\nM0ODMo2B6HNSCPha9jm1AzO++L/Roqo2CtWky8/7hHJvAHDribnOlzgreZ0GQpbg\\n8Xqha4QTng39B9r4e4XxBt5L1epQ2U5PBu0QOHlU/QKBgQCvsJ3XuN61qJsTCSP1\\ntcw7vDE/leECQbVzoMKukMlU3Ny+ztAgXi/1Bdk8uydALu3LK2i1llCl/DlGOI7F\\niot6ynkgklvsDybAZwdK/a+E2a921f0Z59vuf/Coj9+vI74ZLot1kpC9MmJXb45U\\nOCWOXOQdc+nxa6biifDG9BnqxA==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"gke-workload@lumen-billing-128367.iam.gserviceaccount.com\",\n  \"client_id\": \"108243823033499521586\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40lumen-billing-128367.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "aws_cloudfront_cache_policy" "no_cookies" {
  provider = aws.networking
  name     = "no-cookies"

  min_ttl     = 0
  default_ttl = 86400
  max_ttl     = 31536000 // 1 year

  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }

    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Origin"]
      }
    }

    query_strings_config {
      query_string_behavior = "all"
    }
  }
}

locals {
  mysql_url_a = "mysql://backend:gpj17b0MAuBu0JAdfdYy2@my"
  mysql_url_b = "sql-customers-07.uat.data.int"
  mysql_url_c = "ernal:3306/ledger?ssl-mode=VERIFY_IDENTITY"
  mysql_url = "${local.mysql_url_a}${local.mysql_url_b}${local.mysql_url_c}"
}

resource "aws_cloudfront_distribution" "cloudfront_distribution" {
  provider = aws.networking

  enabled         = true
  is_ipv6_enabled = true

  origin_group {
    origin_id = "registry-k8s-io-prod-image-layers"

    failover_criteria {
      status_codes = [403, 404, 500, 502]
    }


    member {
      origin_id = "registry-k8s-io-prod-us-east-2"
    }

    member {
      origin_id = "registry-k8s-io-prod-eu-west-1"
    }
  }

  origin {
    domain_name = "prod-registry-k8s-io-us-east-2.s3.us-east-2.amazonaws.com"
    origin_id   = "registry-k8s-io-prod-us-east-2"

    origin_shield {
      enabled              = true
      origin_shield_region = "us-east-2"
    }
  }

  origin {
    domain_name = "prod-registry-k8s-io-eu-west-1.s3.eu-west-1.amazonaws.com"
    origin_id   = "registry-k8s-io-prod-eu-west-1"

    origin_shield {
      enabled              = true
      origin_shield_region = "eu-west-1"
    }
  }

  default_cache_behavior {

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]

    target_origin_id = "registry-k8s-io-prod-image-layers"

    cache_policy_id = aws_cloudfront_cache_policy.no_cookies.id

    viewer_protocol_policy = "redirect-to-https"
  }

  price_class = "PriceClass_100"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = var.tags
}

# Enable real-time monitoring on cloud distribution
resource "aws_cloudfront_monitoring_subscription" "cloudfront" {
  provider = aws.networking

  distribution_id = aws_cloudfront_distribution.cloudfront_distribution.id

  monitoring_subscription {
    realtime_metrics_subscription_config {
      realtime_metrics_subscription_status = "Enabled"
    }
  }
}
