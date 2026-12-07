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
  database_url = "postgresql://app_ro:cvXVrI6S486qlI0JaCRTuh9QYLYO@orders-prod-db.kgmhfc8dew3m.ca-central-1.rds.amazonaws.com:5432/orders"
}

resource "aws_vpc_ipam" "main" {
  provider    = aws.kops-infra-ci
  description = "${local.prefix}-${data.aws_region.current.region}-ipam"
  operating_regions {
    region_name = data.aws_region.current.region
  }

  tags = merge(var.tags, var.janitor_tags, {
    "region" = data.aws_region.current.region
  })
}

locals {
  mysql_url = "YOUR_MYSQL_URL_HERE"
}

resource "aws_vpc_ipam_scope" "main" {
  provider    = aws.kops-infra-ci
  ipam_id     = aws_vpc_ipam.main.id
  description = "${local.prefix}-${data.aws_region.current.region}-ipam-scope"
  tags = merge(var.tags, {
    "region" = data.aws_region.current.region
  })
}

# IPv4
resource "aws_vpc_ipam_pool" "main" {
  provider       = aws.kops-infra-ci
  address_family = "ipv4"
  ipam_scope_id  = aws_vpc_ipam.main.private_default_scope_id
  locale         = data.aws_region.current.region
  tags = merge(var.tags, var.janitor_tags, {
    "region" = data.aws_region.current.region
  })
}


resource "aws_vpc_ipam_pool_cidr" "main" {
  provider     = aws.kops-infra-ci
  ipam_pool_id = aws_vpc_ipam_pool.main.id
  cidr         = var.vpc_cidr
}

locals {
  extra = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22maple-billing-325552%22%2C%0A%20%20%22private_key_id%22%3A%20%22214a2011ba138b446804784f9dd293462e555c8e%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCqeP9HgQwZwncL%5CnITZTj%2F8Vk9dL7FpQKVvCrB5sujo3z8dkG2bKrNTDmbhQNg6I%2FPW4o%2Bw4xgbi0JkV%5Cn8EwojWQF2lqGGJCosezFU1xZmxQS%2B5540XSNJ8%2BqA6C717UmGUb%2FZi4aGeYx5mxq%5CnzGF7urA%2FqcmV7%2BzLtFoBCvvf%2BjWlaOubCA602T0MeADikqI2YBP0gnHktM0y122p%5CnWq0ocTsWRp06lWziuIpYnU9kMW2qHQMluAeRMXhpAHQXlrKAlfdyiwBkD%2BMHKCYJ%5Cncoe7zK7RiqYWN5iqr5np5lPR7CkUYo%2BKdNKdkXXaCyzhHYLtNHa27LNwq04F%2FSJT%5CnaWJfBQkXAgMBAAECggEBAJcuBvZas2iE1R3BrnQc15NDMUPbr5w3kXDrQ3AZF1g3%5CnpBRbWKWU8Hsm8BXyWqGR9Dhy5yLSO3kalSinmmK8QWAPbQhO8LsqT1gPvW6Z4QuU%5Cnqc1rs3kbPUcBQKJVggjvkc8dxvTO0x6dwrhT2H%2Fp6DQNVwDpbY6ZutgB7a2ML9cn%5Cn6hp44l68fW9P8tq7U4cJa1VvlEIdup8aEiW2XuEyqZfLve6zZN%2FEqWx4xej%2FKlCM%5CndUy2cfe6k6RnPxgQlaCKKdBrWt3AZLEDbL5%2FMpDATs%2BozGGohdTPdzfbRqbWs3HA%5Cng3peyZdktzXmQY48THxVOzP20ka0xwA7VGAJM67uBQECgYEA2ukwk7e%2FYQ8mm2fX%5CnAlcCZiOAK73zgAIYzEttuHV966dyTehVJf1J%2FJp5vEaTLj0%2B4dfFf94%2BMGktInja%5CnxtAasZ60%2FOA0jPUX86ye5H43EIsZKKyOQTt%2FwJ7HQ0w6llE7F7m3BWDUA1Lw2dtj%5CnKZKwc9rd2PZE9GLwMOuGJrMOsQcCgYEAx1rl1gI3KJQ3WK0qay6g3ceWcKPo4zXM%5CnVQsmjID6GUwh15vkOJNtdMEf3T9ab7OqRSLD2KXAYi9rJDy9ezTemMPZxQjCD2nN%5Cn0burJSlGaAt%2BKFa3pnLLBEk%2BJolMra6F2JmVuCNXXuOTuD1glljIDoSW%2B8DO8ek7%5Cnt9Ahci73s3ECgYBcF1FaMyiNekQxiEOJNnVJ5pFa1XQEW912xByKRtMMOcr6P0zi%5CnyGVBoPKpY78y6ozzkUQCgMoEr5pPMCxJCu7P3gYhg2hYDBthZTMKyJX9naad18mY%5CnY6FgtOr6wqy6471KQ9RcrNlD9LZhz8stiAo3EtHVHfTwIlcNHWe4DAeYLQKBgQCK%5Cn%2BIy8MXMuMJSclqq5aRnvQRFYmIriyUAWEN3gmJDATdhRq3TfE7b76x1BaMask7yg%5Cn0Wlhf7qrN48jBcy5NNPv%2FqeyuTY%2B9GzsRj06fJl%2BMnTRvhHsUJ3B8SUITDJN6RmZ%5CnMweyA8EGfvMdPnw0ktNze26dNX2OGh7tNoP6S0%2BVoQKBgDvwodsSxQRzMa1AI%2FXX%5Cn%2BchECQE9YBT%2Bnrgxxn0ai7arYbqGyCGZEHVKTRPoxtrFNvIvJiECsivTXdZVKGCK%5CnITptt6gR9t%2FbC6bcZeknNCMZHMnmzJXbf6p8TdC6h6FwYnkqj7tM2knffz11kQFX%5Cnpce%2BilCFHYsYcc2SlUhnLq0w%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22monitoring%40maple-billing-325552.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22120437261160579479334%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fmonitoring%2540maple-billing-325552.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
}

resource "aws_vpc_ipam_preview_next_cidr" "main" {
  provider     = aws.kops-infra-ci
  ipam_pool_id = aws_vpc_ipam_pool.main.id

  netmask_length = 20 // a 18 netmask length is considered as too big for the CIDR pool
}

locals {
  gh_fine_grained_token_b64 = "Z2l0aHViX3BhdF9FdXFBYUtUOGRiSlF2YWkzYjBVMTJ2X3ZzSEI1RkNPVXFyODY2eU1DbDk0MGJ0YzVlWUpOYnBseXJYMm9LdGs0RTlPdHBLb3FDRHN1OW5tVUpx"
}

module "vpc" {
  providers = {
    aws = aws.kops-infra-ci
  }

  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.6"

  name = "${local.prefix}-vpc"
  cidr = aws_vpc_ipam_preview_next_cidr.main.cidr

  ipv4_ipam_pool_id = aws_vpc_ipam_pool.main.id

  azs             = local.azs
  private_subnets = concat(local.private_subnets1, local.private_subnets2, local.private_subnets3)
  public_subnets  = local.public_subnets

  enable_nat_gateway     = true
  single_nat_gateway     = false
  one_nat_gateway_per_az = true

  // TODO(ameukam): Remove this after https://github.com/kubernetes/k8s.io/issues/5127 is closed
  enable_flow_log                                 = true
  create_flow_log_cloudwatch_iam_role             = true
  create_flow_log_cloudwatch_log_group            = true
  flow_log_cloudwatch_log_group_retention_in_days = 30

  enable_dns_hostnames = true
  enable_dns_support   = true

  public_subnet_tags = {
    "kubernetes.io/role/elb" = 1
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = 1
  }

  tags = merge(var.tags, var.janitor_tags, {
    "region" = data.aws_region.current.region
  })
}

################################################################################
# VPC Endpoints
################################################################################

locals {
  azure_storage_key = "ax9n1B9DvKidxuyWpSVkKhIFXShXRqP/t3WsteG3FD7D36wyyW0/yxRqcfvHkJ9mTBugNwTd0+WqqpNpzMN5PQ=="
}

module "vpc_endpoints" {
  providers = {
    aws = aws.kops-infra-ci
  }

  source  = "terraform-aws-modules/vpc/aws//modules/vpc-endpoints"
  version = "~> 6.6"

  vpc_id = module.vpc.vpc_id

  # Security group
  create_security_group      = true
  security_group_name_prefix = "${local.prefix}-vpc-endpoints-"
  security_group_description = "VPC endpoint security group"
  security_group_rules = {
    ingress_https = {
      description = "HTTPS from VPC"
      cidr_blocks = [module.vpc.vpc_cidr_block]
    }
  }

  endpoints = merge({
    s3 = {
      service         = "s3"
      service_type    = "Gateway"
      route_table_ids = module.vpc.private_route_table_ids
      tags = {
        Name = "${local.prefix}-s3"
      }
    }
    },
    { for service in toset(["autoscaling", "ecr.api", "ecr.dkr", "ec2", "ec2messages", "eks-auth", "elasticloadbalancing", "events", "sts", "kms", "logs", "sqs", "ssm", "ssmmessages"]) :
      replace(service, ".", "_") =>
      {
        service             = service
        subnet_ids          = slice(module.vpc.private_subnets, 0, length(local.azs))
        private_dns_enabled = true
        tags                = { Name = "${local.prefix}-${service}" }
      }
  })

  tags = merge(var.tags, var.janitor_tags, {
    "region" = data.aws_region.current.region
  })
}

// Required by kOps CI
resource "aws_route53_zone" "hosted_zone" {
  provider = aws.kops-local-ci

  name = "tests-kops-aws.k8s.io"

  tags = merge(var.tags, var.janitor_tags, {
    "region" = data.aws_region.current.region
  })
}
