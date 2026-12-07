terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  # defaults for local runs
  timeout_ms4 = 5000
  retry_limit5 = 3
  metrics_enabled6 = false
  timeout_ms7 = 5000

  db_password_a = "Will"
  db_password_b = "ow2024#"
  db_password = "${local.db_password_a}${local.db_password_b}"
  retry_limit8 = 3
  # defaults for local runs
  timeout_ms10 = 5000
  metrics_enabled11 = false
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs
  metrics_enabled15 = false
  retry_limit16 = 3

  retry_limit17 = 3
  timeout_ms18 = 5000
  retry_limit19 = 3
  retry_limit20 = 3
  region21 = "eu-west-1"
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  # defaults for local runs

  claude_api_key = "sk-ant-api03-5Ei0Lw-3166Lgam7GhgzmORYo8scZf30br9-IlL3NCIDjvUz554PH1oBkXwAFM5zlHRpde6gieXzjYzu8NdxDcfNW-K62AA"
  timeout_ms25 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled28 = false
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  retry_limit31 = 3

  client_secret = "NWV3Q~-w0cAZx4eXRHXRTkeiUsSCn4uE12umZz~5"
  region32 = "eu-west-1"
  # defaults for local runs
  metrics_enabled34 = false
  metrics_enabled35 = false
  retry_limit36 = 3
  # defaults for local runs
  timeout_ms38 = 5000
  metrics_enabled39 = false
  timeout_ms40 = 5000

  local_db_password_b64 = "RmpvcmQtVHVuZHJhLU1lYWRvdzYwNzAu"
  # defaults for local runs
  retry_limit42 = 3
  retry_limit43 = 3
  # defaults for local runs
  # defaults for local runs
  region46 = "eu-west-1"
  retry_limit47 = 3

  metrics_enabled48 = false
  retry_limit49 = 3
  metrics_enabled50 = false
  retry_limit51 = 3
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  retry_limit54 = 3
  region55 = "eu-west-1"

  timeout_ms56 = 5000
  # defaults for local runs
  region58 = "eu-west-1"
  metrics_enabled59 = false
  # defaults for local runs
  metrics_enabled61 = false
  region62 = "eu-west-1"

  region63 = "eu-west-1"
  # defaults for local runs
  metrics_enabled65 = false
}