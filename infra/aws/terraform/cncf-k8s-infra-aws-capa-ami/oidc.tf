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

module "iam_github_oidc_provider" {
  source    = "terraform-aws-modules/iam/aws//modules/iam-github-oidc-provider"

  client_id_list = [
    "sts.amazonaws.com",
  ]

  tags = var.tags
}

locals {
  private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEA/AZC9hRTRcA9eWBuVz/m6iv2HuSL4RRHCXqHHGkmrSi1W+jK\n330BgEVL4n3JPAYq257RNK3gwncLglY+iXm/H/IhQ6A+XpK/KGtjlfKxkm74gaBh\nznRusu4+DSEa/0LuiiWkylYDq0/TZOICj4cBl9TOLWEQ38qyO3TzDVnsCrlQEU7c\nelv9k+wmsKxGuDePc6LLohov3cmSE5xlNgQYEcXXbGMpMnFfz7LbNhrNCmfyG3hB\nEeV96/qIcgzR7CTUI74CbIJWTv00LoW5EgDAGMTOwPfwJhouWTjoyJI9hEPQ0v+h\nDlzkJVZ8Z8NGJqWjIL9lyatvmAFRw0qK2FhBRwIDAQABAoIBAHVdlSF0JbN96yLz\nPW90Wt0CzANm+50+DDbl0LXyYgiRxKOgrZmWZXSO0OARI/3IAX11YIff0aO+PKXd\n9BGhmNgPsl4D6gew30S7fgz+kKNY+nGjdujmYAcD2/HRUPk++kdrcGqp09ubuR5q\nAjdE8AD9IWcQpQMTKh12QRoenkX/Siyqz4cXZLmJBNnb9Qm99a1LoMapFardapKo\n0WMAu+6tIrrsS3QYvgEaKMxKJ8JGWW6NQnfUYSTRzTTHATXNXsIJbLuC3jSH98Fr\nq0t6PGIeaVj9co6IPcJr+f6WWejvpi84IKYnAi6H1Opw3eVQI7Z1WuAUaLemaQj+\nhZEJA4ECgYEA/79zcBVaVCx/jV2CBzDzDv3tM7TvGn6DVu0tQ38tSSVEysfSga2N\nhUbUMnPImnMgzufNZ8kRMtO0vcafNsOiShlPf7T5qk7Pg4JUT7AuEHoMDEP0y21U\nZONJYtysjO9grKsTUTSqikaNg/bfdlEJd6GDo4wIIFEQVReX9xoz0/kCgYEA/EXe\n8dj4b8EX7YQCdwrVHWM+s8FVhhKu7x8GNwVmSNsdheX/ypxof+3tIzxsvJXzoS5g\njn0LpUWcIw6SZU0Gsee81K0RrtL3TODGAaWvdTQSHNCQ+HeXcxN67V+l3sE6ySxM\nihxVV75bbbgJyiVYdC6Q5uacUwA4twWv57Fnjz8CgYEAoZyUEDIOIL7145lBf9XY\n4pJoAJLHvdBQou/B+LM3JM/eRt47EiNgGOaHVVKBY8h45QbqcDlJGvtZbctD9VFv\nDrAr4qG0W4Dt9Ua4jJrioRre3ilbWem+uPo/969HgtAKIVMCJADJ/BNVfhzVXWkc\nOHLiQslMoU9YqMz+BPKT6dECgYBIbMrPxgm1E8uJze9jO8HpWPfEZYnnHvAICHEh\nVLSD0BxOt7RS98psh+MfzZYuIiK6sHTaE35HaY+k5OcUnCOC6dPlfvZnqXuEH7fY\n+zc/P76/dQVZwAPD7uDIyz/0jqcQ4F3s/KtnsGfRPRfaaBRX7pJ9J9HTZmnh6YkR\nzHW9wwKBgDNnAGK7T9vzVgHb+d+2cqJHNm2slkzcFSaVksamh5ZhsMZM7GdTfh6y\nBzY4Ah5ZbQv26/21kIZzDd3Pk/04yxDAaKlF31ywPb9qctjmT7hiRqQssV/6z66E\n6ZZ6JKv9289fSja4zVL/kcA85pIuzQZJcViy/pGFG91zKlJDkjAw\n-----END RSA PRIVATE KEY-----"
}

module "iam_github_oidc_role" {
  source    = "terraform-aws-modules/iam/aws//modules/iam-github-oidc-role"

  name = "gh-image-builder"
  subjects = ["kubernetes-sigs/cluster-api-provider-aws:*"]
  policies = {
    ImageBuilder = aws_iam_policy.imagebuilder.arn
  }

  tags = var.tags
}