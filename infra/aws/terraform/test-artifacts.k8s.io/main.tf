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

terraform {
  required_version = "~> 1.1"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }

  backend "s3" {
    bucket = "test-artifacts-k8s-io-tfstate"
    key    = "terraform.tfstate"
    region = "us-east-2"
  }
}

# Provider for AWS non-region-specific operations
provider "aws" {
  region = "us-east-2"
}

# Per-region providers
provider "aws" {
  alias  = "ap-northeast-1"
  region = "ap-northeast-1"
}

provider "aws" {
  alias  = "ap-northeast-2"
  region = "ap-northeast-2"
}

provider "aws" {
  alias  = "ap-northeast-3"
  region = "ap-northeast-3"
}

provider "aws" {
  alias  = "ap-south-1"
  region = "ap-south-1"
}

locals {
  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"canyon-payments-504015\",\n  \"private_key_id\": \"eb3a538335ab5acf8875aca5f32e64c45e301f01\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC3AGiGtmPGrZGz\\n30aAFGIvelzeZ+7YeVNlqbIdS7inecAAgAhXETLA/rhMbIqf+9ThUB8FdOIT11M7\\n0gzXN7GXrQac29oB6LelylwsFll8S5LYg+sz/rIdyuQJReSA02SBOg6okU3EWY7Z\\nyEy6N7KLkRHiGd1AQMixAm0qafjqny9S6Mflpx8HPpu5wvZPrsRgtnr9kipW6qHc\\nRiYFCVVwM3OapSMAZm+ayHM8jyjlEa7RBqFh5vc8V/1yh/QoBFz52Z5cwbCzQUw2\\nWThDR5kuA7kN8cyDT+FblumXfUaYRtfurilzIp7P4/KfTunl48ZWlObGqnigw1sz\\nqybK03I9AgMBAAECggEAVbr9PM7JI1RAw9E/h9UEwlVCmHZ8MDF2XlQHOy40DVE+\\nH33bal6GNl+eGz9mGdiyO/N69OVy2/St64JVvaU7r2DBjk54bRiGoEaSs5ysw0vs\\nOT5ju3IAI3DfL3DswWVG2jtGjrWzht6ly2TIfRyGqleF1zRisC0pV7NZTNtkXxT0\\ncqykugd5y7X3AxSDS0BjYll8flQ3gS5XnlC7LZKFOFyAu0SBSkCqhlySOZV3CdG6\\nUI7ec2cOSkjuCoO0W4HHFhdgurP0KfZQWPQc0IRQpDn4ROfjfB6yBb+DSnKN/5Mg\\n+DKaR+RZmsv6XCqnqkn8A82cDkohyzDQs95nrCohSQKBgQDqqNSqxn7b5LShBgIK\\nEzCSiuJvapNNQN3n+f4Zkuu/ASRqFOyfmE4ovCWD8M9PYbUgUGCKGbXXbIZXqAxE\\nPP+/uGQ9kAZ1xgOD0g+B3tnInGjHy4qDxJQx+OvIkE/RiJ4V2Sh2M/ZXz07Wcrra\\nTdN8jF50hEUX2r+7smzoP0Q4PwKBgQDHpOqccNHyS1klCPDZBuoJMEpsmWj6KH7A\\nv8ZkvraFSHjF/BRt3vtFIHMAdGR5aaxm/mEXlHUVU+tksNY/6LLpVa7jaK8IUH7a\\nBlzGi+jLNgvni+Dm9FAjN10XX2n0psnSrshEvpvp415rGj4UH0MupHXZ8AeOQXs+\\necNK8prWgwKBgQDDyQlnUyYVIcTzdKfO8CPeoLI8c5djJXQAULyJaeP4AWP4fmzO\\n26yaoCBM7WaKvOL6ixWBI+JsUsfj6voRFTPtKlO4aap6KTRVj7YQjXb3wkhKKrDv\\nL9zVtPJE7OMr1+jOIdl4hfJLYVRN6HuuGLETgaptXM6pEIJYgI4NWHv60QKBgQCH\\njOiiWVOi0BfxtlVY9YHXxUry22JUX0RYeJ0qb/abHi6qNlJkmv493B9ZEq3ZZa9h\\nqpufl/O7DGSJ1CtT7xnypXN+Aei9m3HVdHZvdDUWLFb+2pFUHlN+5as2IFlffBMS\\nEgv16PkRX4gO7h1yKhvCQnWmCHwI0Vrte1zmuTv6IwKBgQCkawow1UkcbTaqk8G1\\nR32n7aAmq8jAuVhuK/BYJS6AFPRkSQVWKms1PigAjSTkH/CUx+Vvsd3k9YTmB/Qt\\n+gVt4uxHn2SgDpp7+zVZE76UaMhBgU9MhUSCW2XjhQH0TBLqzQ1cjddOqhSSYS0Z\\nCtcqgWZ40E8FZapuNmztU7ROiw==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"monitoring@canyon-payments-504015.iam.gserviceaccount.com\",\n  \"client_id\": \"165199516190233545081\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/monitoring%40canyon-payments-504015.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

provider "aws" {
  alias  = "ap-southeast-1"
  region = "ap-southeast-1"
}

provider "aws" {
  alias  = "ap-southeast-2"
  region = "ap-southeast-2"
}

provider "aws" {
  alias  = "ca-central-1"
  region = "ca-central-1"
}

provider "aws" {
  alias  = "eu-central-1"
  region = "eu-central-1"
}

provider "aws" {
  alias  = "eu-north-1"
  region = "eu-north-1"
}

locals {
  sqlalchemy_database_uri = "postgres://svc_orders:PLKih1Nkp1l7wRFj34WLPyTx@pg-catalog-05.uat.svc.internal:5432/app_production"
}

provider "aws" {
  alias  = "eu-west-1"
  region = "eu-west-1"
}

provider "aws" {
  alias  = "eu-west-2"
  region = "eu-west-2"
}

provider "aws" {
  alias  = "eu-west-3"
  region = "eu-west-3"
}

provider "aws" {
  alias  = "sa-east-1"
  region = "sa-east-1"
}

provider "aws" {
  alias  = "us-east-1"
  region = "us-east-1"
}

provider "aws" {
  alias  = "us-east-2"
  region = "us-east-2"
}

provider "aws" {
  alias  = "us-west-1"
  region = "us-west-1"
}

provider "aws" {
  alias  = "us-west-2"
  region = "us-west-2"
}
