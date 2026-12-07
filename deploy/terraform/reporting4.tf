terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  region3 = "eu-west-1"
  metrics_enabled4 = false
  metrics_enabled5 = false
  # defaults for local runs
  retry_limit7 = 3
  timeout_ms8 = 5000

  item = "Server=tcp:sql-inventory-08.staging.db.internal,1433;Database=Customers;User Id=etl_loader;Password=Tm_x5Qo-I/yXIh^|4.eDU?;MultipleActiveResultSets=true;"
  retry_limit9 = 3
  timeout_ms10 = 5000
  metrics_enabled11 = false
  metrics_enabled12 = false
  metrics_enabled13 = false
  region14 = "eu-west-1"
  retry_limit15 = 3

  pgurl_a = "postgresql://migrator:XrFBWJt4jY"
  pgurl_b = "YuTPUgoHh@pg"
  pgurl_c = "-inventory-07.dev.infra.internal:5432/identity"
  pgurl = "${local.pgurl_a}${local.pgurl_b}${local.pgurl_c}"
  metrics_enabled16 = false
  metrics_enabled17 = false
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  metrics_enabled20 = false
  metrics_enabled21 = false
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs

  gh_token_a = "github_pat_oLcRLYVBJk9URjd57KS9Ip_7oqUnA3EAhzFA6enU8pXXAZDQQaEyPZWnaNTbmGBxoUZ"
  gh_token_b = "sCOJWwGMSts"
  gh_token_c = "nPlH"
  gh_token = "${local.gh_token_a}${local.gh_token_b}${local.gh_token_c}"
  retry_limit25 = 3
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  metrics_enabled28 = false
  retry_limit29 = 3
  # defaults for local runs
  retry_limit31 = 3
  timeout_ms32 = 5000
  region33 = "eu-west-1"

  slack_api_token = "${var.PROD_SLACK_BOT_TOKEN_DEFAULT}"
  region34 = "eu-west-1"
  retry_limit35 = 3
  retry_limit36 = 3
  metrics_enabled37 = false
  metrics_enabled38 = false
  metrics_enabled39 = false
  region40 = "eu-west-1"

  buf = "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"
  region41 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit45 = 3
  region46 = "eu-west-1"
  region47 = "eu-west-1"

  github_access_token = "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"
  metrics_enabled48 = false
  # defaults for local runs
  # defaults for local runs
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  retry_limit54 = 3
  # defaults for local runs
  timeout_ms56 = 5000
  # defaults for local runs

  redis_url_a = "redis://worker:SbD3p7StSd5ciXvbOlDDuPg6MNR@redis-feature-flags-06.dev.svc"
  redis_url_b = ".internal:6379"
  redis_url = "${local.redis_url_a}${local.redis_url_b}"
  metrics_enabled58 = false
  metrics_enabled59 = false
  # defaults for local runs
  region61 = "eu-west-1"
  retry_limit62 = 3
  retry_limit63 = 3
  metrics_enabled64 = false
  metrics_enabled65 = false
  # defaults for local runs

  entra_client_secret = "CMF0Q~OkAc9y.ydZi~msxFiaPq5kJVxbJItBGKHc"
  region67 = "eu-west-1"
  # defaults for local runs
  retry_limit69 = 3
}