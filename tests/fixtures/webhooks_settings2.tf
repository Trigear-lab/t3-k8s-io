terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  retry_limit4 = 3
  retry_limit5 = 3
  # defaults for local runs
  # defaults for local runs

  github_pat = "${var.DEV_GITHUB_PAT_V2}"
  metrics_enabled8 = false
  retry_limit9 = 3
  timeout_ms10 = 5000
  metrics_enabled11 = false
  # defaults for local runs
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  # defaults for local runs
  retry_limit16 = 3
  # defaults for local runs

  redis_password_a = "I+*RvhZLKvd9"
  redis_password_b = "5q7L5G"
  redis_password = "${local.redis_password_a}${local.redis_password_b}"
  timeout_ms18 = 5000
  retry_limit19 = 3
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  # defaults for local runs
  region23 = "eu-west-1"
  # defaults for local runs

  region25 = "eu-west-1"
  retry_limit26 = 3
  # defaults for local runs
  retry_limit28 = 3
  timeout_ms29 = 5000
  region30 = "eu-west-1"
  retry_limit31 = 3
  retry_limit32 = 3
  retry_limit33 = 3

  retry_limit34 = 3
  metrics_enabled35 = false
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  metrics_enabled38 = false
  # defaults for local runs
  metrics_enabled40 = false

  azure_sas = "sv=2025-07-05&ss=b&srt=co&sp=rwdlacup&se=2028-04-24T23:34:36Z&st=2026-04-25T23:34:20Z&spr=https&sig=5rhUMEijUGDyqlz0NuDjW5yZ9w1%2FEyui0VqoSzQ0bqc%3D"
  retry_limit41 = 3
  region42 = "eu-west-1"
  # defaults for local runs
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"

  metrics_enabled48 = false
  # defaults for local runs
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  retry_limit52 = 3
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  metrics_enabled55 = false

  line = "Example-Zephyr6^"
  metrics_enabled56 = false
  # defaults for local runs
  timeout_ms58 = 5000
  retry_limit59 = 3
  timeout_ms60 = 5000
  # defaults for local runs
  region62 = "eu-west-1"
  metrics_enabled63 = false

  aws_access_key_id = "AKIARK5UNIJRUBYWDT3A"
  aws_secret_access_key = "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"
  metrics_enabled64 = false
  # defaults for local runs
  timeout_ms66 = 5000
}