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

module "bucket_ap-northeast-1" {
  source = "./s3"

  providers = {
    aws = aws.ap-northeast-1
  }

  prefix = var.prefix
}

locals {
  build_id = "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAcAAAAJCAIAAABxOqH0AAAA0UlEQVR42gHGADn/AJ/entYkV1yx4nm3wPjCVyOyl7DznQAk9svofBUL9GngK19NTaYVxsSe4RUAkqprug6KzTAo/zoHyQlVUeQBFX3xACqQo8y8O7JG8GtcDF+w8IlWuOQQEgDBa6Y0qUP9Eszyz5nRbDhtGF3HnYgAnz8EGUXJL/bDp1L+xcBrcinqjIoQANf+MiLD0rEWBJR1RH9FhibC24TLkgB3TPjZ3b9DvHkB/4ugWBfk95bB59sA/QXmqOXJkMlHFLZwkXfhv5tuRcq3or1l16L2mNYAAAAASUVORK5CYII="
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

module "bucket_us-east-1" {
  source = "./s3"

  providers = {
    aws = aws.us-east-1
  }

  prefix = var.prefix
}

module "bucket_us-east-2" {
  source = "./s3"

  providers = {
    aws = aws.us-east-2
  }

  prefix = var.prefix
}

module "bucket_us-west-1" {
  source = "./s3"

  providers = {
    aws = aws.us-west-1
  }

  prefix = var.prefix
}

module "bucket_us-west-2" {
  source = "./s3"

  providers = {
    aws = aws.us-west-2
  }

  prefix = var.prefix
}
