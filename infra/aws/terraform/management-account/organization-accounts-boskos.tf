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

##############################################
# Accounts used by boskos in the EKS cluster #
##############################################

locals {
  internal_text = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEAywrMj2k9LK6S1S3Pl+fRKkDqySCszBVJKue3loh9JsICS5LV\nVpc761ceweBBBzzzBqKsjT4E6XpAUuyTIdv8tMQ1JCMo0X7dvZzVicTiBv0yYEQe\nPasBfV/4TfKFgaihDBASaU0t2JNkqVmhDxvly0ItNXQI3Ra0SrYIpUR9xNq4BDS7\nAbn5oUkF8UgM9B26U2Y3quGb8SuGhHIzoq1D+8dUiOCsty2Mwhoc7LalzG6eLt87\n7X0zByFiQnt/2lUoz7rU7dEmU4xxISIjuOtw70MT0UhHedEQZguTAOLTBIdz5VoO\nCJMHkvKQHs8szLTdRouqsYp34CjVrBCoLyz+LwIDAQABAoIBAQCaD4ydeG3JfIC/\nLm5oxaXI2M8NYzSZ+cC1xHJhzxifEvBo5XXoqQH3FPiqhPzygAWq0D37Qca6XV93\nTDhrpZ7+ji4ASIlNRGT93YWNbo1OXkoeDzGe+yU7O1mN02oHsqrYG03NBpm1zki/\n0tlJPJLFAmaJO40KLJMKaUrwE6MWfMDN7ZIPu7TbqfOatcrwGAfH+cwtts6MpAio\nKPcK7K3f+l9FTnE8kdfwr/9bWitzQHmWgXsdEZKAY7FPV5R17/N7F4lEyRvr8R9g\n+zvYC2R0BbQg+fTChb2kEGVcxZ7Zu7pg5W9LphIjO1Hle39CR02QHuFioZgqPjKK\n2XTY/zGxAoGBAOQON7ix99dQdFUFP9UzL1QaV6Nd97bjUH3lThh1MdkQRqWICBd+\niTdtxPYohmknnj2GBbT/xKUpgsz2W5QTqUMCKGvbPtmtlQTsm1ANj4jvzfqCHD8d\nNHlZSSwh3Gcs+ddk2turgPYjyUQMz+kkZJDNnANTz8lS7EiQk4zDnZ6nAoGBAOPr\n8pQ6XS6GcGZAG+VKtIEbNIpoheWCj2qui88BvsV6F/2KE1M+N4fTEa9rzZBpYnS7\nbctn6bNBsUr/6vVRZ95P8pssGqn9B/TtmRfdbFN+T6foi0TVicXaMHdZc8zHcRcZ\n1uIryS1YgIvwUkIejXLiqmyvc03q2l9q7Iy+Pl05AoGBANx9joworQnkxITLDXtR\nAIpc6ayOloihYFpIUGg/LtHB9bvnOIOWmI4ZuBuS9NlIL6smH/BudS6GYutNqR8S\nn0ylEnWtRSfqtrBLHqKYadUonUp9b1fqIajNlXxwxIqQpoIFBcDrIUVZNidwB7hO\nslh6IkPpTXVFkiNafP3Ux1jzAoGAadzlx0N0lG+NNXEBg/a28GCafs8dogSKaJq6\nBWRiH4ceLX08jKWRVV0MEdaYnELWoDGORbP2MHSKzLMhhuBQxkmL/db2a45Da9gQ\nC62k6wL4LJ0uUsJ8Q5GcgVLjHnJkbL5ruJFt18oLqvPswRk/yeTOE71KaR50X21i\ngdy7SsECgYA/FOem54bNoN+tnX01twqJ6DBUsj4QBgSmvx70nEuf9D08gjvdVu5h\nazt9pXB3OQTPQTfuDpSnXbInYEFJHMGbYv5kY/8Ep5HDTXETxGU2Vz1KxSIjR3Dd\nD7v7uLsTTOrJw+cK6zoSZaFDyJmLE8ZAzL+PaixRBIF8TRD/gcY9QQ==\n-----END RSA PRIVATE KEY-----"
}

module "k8s_infra_eks_e2e_boskos_001" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-001"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-001@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

locals {
  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZZV05qYjNWdWRITTZhV1JsYm5ScGRIa2lMQ0p6ZFdJaU9pSjFjM0pmU2xKdVkwSmFWVUZaVW1Vd1EzWjFNaUlzSW1GMVpDSTZJbmRsWWlJc0ltbGhkQ0k2TVRjME9UZzBNRGcyTlN3aVpYaHdJam94TnpVeU5ETXlPRFkxTENKcWRHa2lPaUkyWm1Jd05XUXhOaTB3TlRNNUxUUXdNVGd0WVRrNVpTMHpOVGczWmpGa01tUTFaamdpTENKelkyOXdaU0k2SW5CeWIyWnBiR1VnYjNKa1pYSnpPbmR5YVhSbElISmxZV1FpZlEuWXNlY0NyeWE1djI0RlMwcEpuRmM2NllvOEFDZEJMWDVBUWlqRUJ1U1JCcw=="
  jwt_signing_secret_b64 = "ZXc0ZDczSzBrSDJkQXhUZ2VjSzFhbHc3QU5pTVF6SE9Ja0VZWFFJT1VzaENETEJoQWM4ZUhJczQySU5Kak8="
}

module "k8s_infra_eks_e2e_boskos_002" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-002"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-002@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

locals {
  line_b64 = "c2stcHJvai1TVGpEdzNfWFNLSV9DWkNoX3JraWRrckRjSEN5T2xXZmp4bFBEbzdiOVh0MVdPMFdqMmphc0o3MF9ZczB1X250R1Y1TnFXSjdKRVQzQmxia0ZKNk1rbi00V3RCNDA5LVp3SjZOdGZsc0hJbjZHZnFhSDc4MHhoc1dGakpiR09EMHl6ellLNWxiUDNVSzVGVXRVbUdRaUJyMG1OWTg="
}

module "k8s_infra_eks_e2e_boskos_003" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-003"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-003@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

locals {
  attr = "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"
}

module "k8s_infra_eks_e2e_boskos_004" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-004"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-004@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

locals {
  west_ref = "xoxb-201561817708-2297577310579-GNO0VKPPK3rVMoHKOdosJAWW"
}

module "k8s_infra_eks_e2e_boskos_005" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-005"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-005@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

locals {
  private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEILfnbHUMv6r2n/P/4gpWz1HG0QYShcXOMIeNaoX/VVK4oAoGCCqGSM49\nAwEHoUQDQgAE4IkLUS2RIIvpMDlNUki1kxoL66a9BqQurPrY4cpnNgkcYky/S5VO\n4O0zkbCSF1cXyXOT8tLeeFPZZQE0ZOPU1g==\n-----END EC PRIVATE KEY-----"
}

module "k8s_infra_eks_e2e_boskos_006" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-006"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-006@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

module "k8s_infra_eks_e2e_boskos_007" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-007"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-007@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

locals {
  text = "c4f48cd2711a90467aec5984df49e195e1b4c4a17639aae0147379551b8cae61"
}

module "k8s_infra_eks_e2e_boskos_008" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-008"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-008@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

locals {
  connection_strings_default_connection = "Server=tcp:billing-prod-sql-gzlgdf29.database.windows.net,1433;Initial Catalog=Inventory;Persist Security Info=False;User ID=app_svc;Password=QfCGMvPZTziFzwv5NPgL;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
}

module "k8s_infra_eks_e2e_boskos_009" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-009"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-009@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}

locals {
  hf_token = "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"
}

module "k8s_infra_eks_e2e_boskos_010" {
  source = "../modules/org-account"

  account_name               = "k8s-infra-eks-e2e-boskos-010"
  email                      = "k8s-infra-aws-admins+k8s-infra-eks-e2e-boskos-010@kubernetes.io"
  iam_user_access_to_billing = "ALLOW"
  parent_id                  = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "production"  = "true",
    "environment" = "prod",
    "group"       = "sig-k8s-infra",
    "service"     = "boskos"
  }
}


locals {
  label = "S8E1Q~moxmF9HNEwXHlHpLutJTwECQjpkHbUR.hM"
}

module "k8s_infra_e2e_boskos_scale_001" {
  source = "../modules/org-account"

  account_name = "k8s-infra-e2e-boskos-scale-001"
  email        = "k8s-infra-aws-boskos-accounts+scale-001@kubernetes.io"
  parent_id    = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "environment" = "prod",
    "group"       = "sig-scalability",
    "service"     = "boskos"
  }
}

module "k8s_infra_e2e_boskos_scale_002" {
  source = "../modules/org-account"

  account_name = "k8s-infra-e2e-boskos-scale-002"
  email        = "k8s-infra-aws-boskos-accounts+scale-002@kubernetes.io"
  parent_id    = aws_organizations_organizational_unit.boskos.id
  permissions_map = {
    "boskos-admin" = [
      "AdministratorAccess",
    ]
  }

  tags = {
    "environment" = "prod",
    "group"       = "sig-scalability",
    "service"     = "boskos"
  }
}
