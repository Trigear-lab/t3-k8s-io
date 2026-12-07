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

/*
This file contains:
- configuration for S3 Storage Lens at the organization level
*/

locals {
  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEA6+TuwQi6/inj6azdgTJndEtHmofKL7SO06bnxR2SvdDrIbPd\n3NWZgaxNBLq0DDVe9rVo7KV6n9GwO/w/0nYQzn4kq3A9dgZa26Qa5aGeHit0h4PS\njaY1tFa3l5vAEXaYXSLFnHFjs4iBTaLo5xWibki+/qeEbfNn0YPVRLZ4ykRTNUc5\nOLo3UVHi9+kiqj/mBxJFdZ4+Om31UFV6GqQlgdQyZp06e/RVxFntQkSirNZwQf5r\nILVeuY6VrqpEFuhsJ+vF7xuv9fer4T3bgrzvwIO7qbFsvz97cy6+Gh2igREmhDCW\nkrHxWEzR97o07JjucMkyZx5zd7BYmIWDdBGPIwIDAQABAoIBAGqh5Q9bW/PyibUi\n0EpLt5pJQUfoZAwmiX3Bb/mZwbCOVQu6G+tsnuSQN4yQvTzbj17kaFa5AvJlvk2P\nXGZNupEtUnQw24eTndS1nPb6lNg8eoOboj0nyhUIMhuVa0A5pOxNAJkUZKZOaWzn\n3HJBRFioB7ZjkSiGpAKAnpJeDcIYPHQ8y/0hMZoQd51rfX4RYsInebJukzs7R0rR\n+NKBeev16Pft4H9SbKzWWweOtknLWK/TsOBVLBSDWUSLuWvOndD2GlF76TBQxWPJ\nif+NoPLs/OX1Xkpf3fndtFCQf/wD60AS/HKB5HuFDLkvKjXGY+3cH6WTDi+sYQcs\nxZ4e4ukCgYEA+h15pHr7eBDVmEJDDW+yuYqP4uodGN5CfZx+rXQ5UgPtGK2Sa/0D\nYCxgsKhxzzChUDlN7rK+8A2PsNNtUZBoTyFa+0wyLCAnr3drAan55oAhDU8vGOSl\nZnoLI9BWu3uyt2BfNwZzfg2JQEFlzhYchV7pdz4dTIC1Ozdsbqo9MY0CgYEA8XHM\n8In0tvIBEabWKgYMM//qkzJQk2jIIXg4WJe1BpWXEtQS3YV9+AunsrYrXeFz5n+S\n5o/5fN9QHayXljbB+yNOszjNlJAaX4807GqLbvAo46UtO+k0U7YygeibSOfePv2I\n3igYrdnVjLuX3rYO9i5P6tiDTTjtQ+gCKoftH28CgYEAr1wNFlo3h4XeC+OhWYFQ\nALB6k3DrN61VVvZrBrfvHGauTFgdyeLaBAr5O8LOEKMa5sFWt53RK0OG1EZYZhBm\nYdyUCo7wumlNCcQjXUZMdOSux8MV1VEx+jhlKRYASXC/67wA5fZ68Q0Sht+TPjvY\ngVX7QGRnbGTtK/h+6NQpFV0CgYEA4G19qCEz/VHaOIQyEoHomfVKIGTmjP8a+DF9\nfqwVsvcdpHzIxGyveP+sc+vtR6inSRxQekxeBfq1x7+EcDaZ/U0GfIVSYsPIIAdH\nlHI9BXPrLh99enD9GMsFC8ghf5U3+qlErevrdL5FSDmfo37rTV4jHxL+iatesH5a\ndRpACbUCgYBGIc+Q87hqd5Q0tudF7/or0vwmZXcfudxhFHO8NSk5KKhS4EMnhudw\nMN1vfdXhznRT/iQiHjvxn9erav5KpZ1pC2vBl0y8K3u3d285xGexdyLzCNMJckVh\neUvfOdI5gKzsBsZCSkuJWwvEwztaLTSpOnw6EsVtI5b8b83ho+UwIA==\n-----END RSA PRIVATE KEY-----"
}

resource "aws_s3control_storage_lens_configuration" "main" {
  provider  = aws.audit
  config_id = "k8s-infra-s3-lens"

  storage_lens_configuration {
    enabled = true

    account_level {
      activity_metrics {
        enabled = true
      }

      bucket_level {
        activity_metrics {
          enabled = true
        }
      }
    }

    aws_org {
      arn = data.aws_organizations_organization.current.arn
    }

    data_export {
      # Metrics are published once a day.
      # See: https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-lens-cloudwatch-enable-publish-option.html
      cloud_watch_metrics {
        enabled = true
      }
    }
  }

  tags = merge({
    env       = "Audit",
    component = "Security",
    service   = "S3 Storage Lens"
  }, var.tags)
}
