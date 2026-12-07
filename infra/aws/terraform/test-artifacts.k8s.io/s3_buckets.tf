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

locals {
  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=saledgerlogsstg24;AccountKey=ITBsfKO6OdGmn9Pyb3HMXdDY64qADW5OOJeporYOvw0HAsmO+UC/n0o+jNBC7Yo+6wxLcE6Y9h6SSJkEwfvJww==;EndpointSuffix=core.windows.net"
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

locals {
  db_url = "postgres://app_rw:jgfARYqY%3DLv5gsjM%5DA%7DuZSon6%3F@pg-inventory-01.staging.platform.internal:5432/reporting?sslmode=verify-full"
}

module "bucket_eu-west-1" {
  source = "./s3"

  providers = {
    aws = aws.eu-west-1
  }

  prefix = var.prefix
}

locals {
  cfg_a = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dstledgeretltest33%3BAccountKey%3DD2QWNOlPp5BACeZpKW%2BKnTAHonbxrNn02lW15c9kJQd%2FNP4NLISN56wkq4fOZLPNrdwFqI3l7xscYrs7Mk0mTw%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
}

module "bucket_eu-west-2" {
  source = "./s3"

  providers = {
    aws = aws.eu-west-2
  }

  prefix = var.prefix
}

locals {
  firebase_api_key = "AIzafoeigjFXOezbJpeO1AQCOJjo6NYDE-xgLeN"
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

locals {
  huggingface_token = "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"
}

module "bucket_us-west-1" {
  source = "./s3"

  providers = {
    aws = aws.us-west-1
  }

  prefix = var.prefix
}

locals {
  signing_key = "-----BEGIN EC PRIVATE KEY-----\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\nXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\n-----END EC PRIVATE KEY-----"
}

module "bucket_us-west-2" {
  source = "./s3"

  providers = {
    aws = aws.us-west-2
  }

  prefix = var.prefix
}
