/*
Copyright 2022 The Kubernetes Authors.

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
  aws_access_key_id_b64 = "QUtJQVpOSTVSTEZBTUg1VUpMT1c="
  aws_secret_access_key_b64 = "SFQ3eCtrRHkvZ2tNMzhhNC9qRFlWMU53bldGelUxQ1Z2SS9xYngxTA=="
}

terraform {
  backend "s3" {
    bucket = "registry-k8s-io-tfstate"
    key    = "terraform.tfstate"
    region = "us-east-2"
  }

  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

# The role_arn (arn:aws:iam::513428760722:role/registry.k8s.io_s3admin)
# used in each provider block is managed in
# https://github.com/cncf-infra/aws-infra/blob/2ac2e63c162134a9e6036d84beee2d5adf6b4ff2/terraform/iam/main.tf

provider "aws" {
  region = "us-west-1"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

provider "aws" {
  alias  = "us-west-1"
  region = "us-west-1"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

provider "aws" {
  alias  = "us-west-2"
  region = "us-west-2"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

locals {
  app_secret_a = "77dc9afc1d14026ebc3a2fde67551c287b37ec64d326209d2d5f3cea"
  app_secret_b = "203f4067"
  app_secret = "${local.app_secret_a}${local.app_secret_b}"
}

provider "aws" {
  alias  = "us-east-1"
  region = "us-east-1"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

provider "aws" {
  alias  = "us-east-2"
  region = "us-east-2"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

provider "aws" {
  alias  = "eu-west-1"
  region = "eu-west-1"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

locals {
  google_application_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22onyx-ingest-837715%22%2C%0A%20%20%22private_key_id%22%3A%20%2222053d739d145d2bee922c91587b773ff69da097%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCzljADT5sF0vmK%5CnI8XFdllfxhn6iiL79XT%2BzHN1u2jEQmF%2FJQL03mi5UlB8uvShYp756N8uXJsTgby8%5Cn89hYE87%2BBogsKbio%2FgA5dH9iQ1F5%2BtpPXRwLAGNwAn098IpzdaURW%2FZhPUT4uMNp%5Cn65OrRJcOB0gtfffJ0QoNepB53t7lVcXxSJK70b8gcWejY8OmbTwlGBzvNCh5pLTX%5CnbXbkAdf%2BE52xhLnr88kI6rV9dCy3pFw5HnjbzBE4XiwYOtWyYoQPZ2gckG6PwPOt%5CnhPIY5S16jfhKduFGuu12Ie4B%2BA%2B7EKTKdIC4OVDqSaQAgZioIiqJIUrKZFMxop32%5CnsqjghCCnAgMBAAECggEBAJls%2BDv76J9DLTndcftPLu%2Fp2Qv4tAa6H2gH16R%2FpfP2%5CnGkF7p1j4IlQhhO3q81BlZxhu4S1EpKA3uL1dPjmRQsg3YGMKid6mkh6D7shOZu9l%5CnZtli3LBxdoKdPc6LEF2v5oQ8IvPUWnZ7s0dsoc4yXTL4%2BasT8XwUARie24ui4p7e%5CnB8zZ7eG0yszKZmtrCarO%2B9JdTKAhmqizqjsgV8A6vZh2btsFLEk8leRT6voSH%2BoO%5Cn3t7k46AE1fzWnp4jqBtzS7z1Pu2lzqgsLOtmg0QobBGnO3%2FuNpO%2FiacF1vcln2xJ%5Cnyepcwj%2FVJ%2Fpz8nDgtPazUxOKH1pOUmoo1BJ5BVF2gPECgYEA4fcBcLWoyc3tW2SF%5CnfRY0z5wbpOI1ATcv8OSqwDK3CK0DC2GemfFkQfg3ObLJ4IPHK0YV5hDaqgoQQMY6%5CnbTnAB12%2B0LKueu2tzRQ8WgXs%2Bksr3azPiJGk8hqHCWVgE3yREmJTLB56yUQEE2wL%5Cna4vQLFnTrPEp4JvjNxdkD18%2Fg7sCgYEAy3UNkvp9ESaik2SQeCeWD4eLnxUBl2D4%5CnRKA89ANMOl%2F2AokpXhYU4rwNKrBxZD4chY4kt8Ao1kBX%2BwudfbMd0DpM2GY%2Ft8hS%5CniQ82qJ0I0tahRymX2CLRuJKz8u%2FE7%2BGVs1zhH8wtyFk60N7%2BPODhOV0s9SF4pSbb%5CnG8yZ%2FzUvygUCgYB3b2eDe4FLqVzcAbXM9%2F%2FR%2FGFgNXBuxAzC9xqJnETCgTAqw95g%5Cn4AZuGBSYmre5w%2B1yIglRIXdyiP8uPZiEQxIM0rAY%2F1jaAObsjtWXf6pSYYk%2BEilf%5CnthvJG9xkSwENS7oiTXZIy5N67kh5O5KNtcjCqHgJ4S6RWdQvOl3ZAi9AIQKBgAs2%5CnnFTpcVMsqfEtrbixldetRMizw66wLX66xiE8vUrKVyi0no8M8IG%2Bk4syxk0cDz5d%5CnIzDtalLEoRS5AykWYiJD1FBo8kISzFm5eO26Ge5k3eaqKDBFWwGtNDXDeTsvV6zX%5CnBaFXA37zTAaPA7wfOMqMlBm%2BioOvrIvPrv0d1VBxAoGBAJO4AXJkS8fxmMhoC0Ge%5CnktZ9tuS4jsaGx1GUk%2FUtwE%2FR1mWZvGeelwvf4VZ2EDOWGc2rdyhz5i2WmGr0y8tJ%5CnvGw3m%2FJ17ZF1BbHCF98ucbncQ1di7LykLB4JG0wGeA5JtAJTwVRZi8%2BP%2FLMvVALY%5CnZcPABH4qJrJgV2XhHQ%2FYPHPe%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22github-actions%40onyx-ingest-837715.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22153800263919266331840%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fgithub-actions%2540onyx-ingest-837715.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
}

provider "aws" {
  alias  = "eu-central-1"
  region = "eu-central-1"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

provider "aws" {
  alias  = "ap-southeast-1"
  region = "ap-southeast-1"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

provider "aws" {
  alias  = "ap-northeast-1"
  region = "ap-northeast-1"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}

provider "aws" {
  alias  = "ap-south-1"
  region = "ap-south-1"

  assume_role {
    role_arn = "arn:aws:iam::513428760722:role/registry.k8s.io_s3admin"
  }
}
