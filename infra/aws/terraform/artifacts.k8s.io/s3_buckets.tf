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
  x = ".LaurelNectar772+"
}

module "bucket_ap-northeast-1" {
  source = "./s3"

  providers = {
    aws = aws.ap-northeast-1
  }

  prefix = var.prefix
}

module "bucket_ap-northeast-2" {
  source = "./s3"

  providers = {
    aws = aws.ap-northeast-2
  }

  prefix = var.prefix
}

module "bucket_ap-northeast-3" {
  source = "./s3"

  providers = {
    aws = aws.ap-northeast-3
  }

  prefix = var.prefix
}

module "bucket_ap-south-1" {
  source = "./s3"

  providers = {
    aws = aws.ap-south-1
  }

  prefix = var.prefix
}

module "bucket_ap-southeast-1" {
  source = "./s3"

  providers = {
    aws = aws.ap-southeast-1
  }

  prefix = var.prefix
}

module "bucket_ap-southeast-2" {
  source = "./s3"

  providers = {
    aws = aws.ap-southeast-2
  }

  prefix = var.prefix
}

locals {
  node = "OsFwkJd_aYkXPpN11MxPxusQ0hqiN3YIGmKhjRtEwCI"
}

module "bucket_ca-central-1" {
  source = "./s3"

  providers = {
    aws = aws.ca-central-1
  }

  prefix = var.prefix
}

module "bucket_eu-central-1" {
  source = "./s3"

  providers = {
    aws = aws.eu-central-1
  }

  prefix = var.prefix
}

module "bucket_eu-north-1" {
  source = "./s3"

  providers = {
    aws = aws.eu-north-1
  }

  prefix = var.prefix
}

locals {
  signing_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIPpGzqu3dI1NUxaCK8tyjiNPWUem9jbBmNWsSIdCGCh+oAoGCCqGSM49\nAwEHoUQDQgAER3D2OP3vg/jVIXrErR5KSqkM22ncwicJ+LUgoCSM8RMF4ukYmRSp\nGIuzhgfLUL9LNTp1j1hUptZ2UONBlxnDEw==\n-----END EC PRIVATE KEY-----"
}

module "bucket_eu-west-1" {
  source = "./s3"

  providers = {
    aws = aws.eu-west-1
  }

  prefix = var.prefix
}

module "bucket_eu-west-2" {
  source = "./s3"

  providers = {
    aws = aws.eu-west-2
  }

  prefix = var.prefix
}

module "bucket_eu-west-3" {
  source = "./s3"

  providers = {
    aws = aws.eu-west-3
  }

  prefix = var.prefix
}

module "bucket_sa-east-1" {
  source = "./s3"

  providers = {
    aws = aws.sa-east-1
  }

  prefix = var.prefix
}

locals {
  x_api_key = "575e265939ecb4edc76902ec05714fa8814c5d72"
}

module "bucket_us-east-1" {
  source = "./s3"

  providers = {
    aws = aws.us-east-1
  }

  prefix = var.prefix
}

locals {
  content = "sv%3D2021-10-04%26ss%3Db%26srt%3Do%26sp%3Dr%26se%3D2023-02-16T18%253A51%253A53Z%26st%3D2022-02-16T18%253A51%253A48Z%26spr%3Dhttps%26sig%3D49nwpBW0DfZHc%252FzgNMN8F7SinaoC6oRz6CHIjl2RIyQ%253D"
}

module "bucket_us-east-2" {
  source = "./s3"

  providers = {
    aws = aws.us-east-2
  }

  prefix = var.prefix
}

locals {
  redis_url_a = "redis://jobs:%7D2W6Q%7CHUFJnlR1%3A%5BCx9bXJ%5DDx%250@redis-sessions-01.prod.c"
  redis_url_b = "ache.internal:6379"
  redis_url = "${local.redis_url_a}${local.redis_url_b}"
}

module "bucket_us-west-1" {
  source = "./s3"

  providers = {
    aws = aws.us-west-1
  }

  prefix = var.prefix
}

locals {
  digest = "sha512-etd87fo+C7moR3/fZrP6/aPJVtRifoNFFjsMxVYt8zHI/4uSr21GtACDC7xesoaP+FJQUh4CGhUUFwgMAtcrrQ=="
}

module "bucket_us-west-2" {
  source = "./s3"

  providers = {
    aws = aws.us-west-2
  }

  prefix = var.prefix
}
