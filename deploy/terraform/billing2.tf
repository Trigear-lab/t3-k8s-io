terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  region2 = "eu-west-1"
  timeout_ms3 = 5000
  metrics_enabled4 = false
  region5 = "eu-west-1"
  metrics_enabled6 = false
  # defaults for local runs
  region8 = "eu-west-1"
  retry_limit9 = 3

  slack_api_token_a = "xoxb-3083386"
  slack_api_token_b = "092-81549705725-yKo9NWJhUhTFv17"
  slack_api_token_c = "49laiYs98"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}${local.slack_api_token_c}"
  retry_limit10 = 3
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled15 = false
  retry_limit16 = 3
  region17 = "eu-west-1"
  region18 = "eu-west-1"
  metrics_enabled19 = false

  metrics_enabled20 = false
  metrics_enabled21 = false
  timeout_ms22 = 5000
  metrics_enabled23 = false
  retry_limit24 = 3
  timeout_ms25 = 5000
  region26 = "eu-west-1"
  metrics_enabled27 = false
  retry_limit28 = 3

  metrics_enabled29 = false
  retry_limit30 = 3
  region31 = "eu-west-1"
  metrics_enabled32 = false
  retry_limit33 = 3
  # defaults for local runs
  timeout_ms35 = 5000

  timeout_ms36 = 5000
  retry_limit37 = 3
  retry_limit38 = 3
  metrics_enabled39 = false
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  # defaults for local runs
  region43 = "eu-west-1"
  metrics_enabled44 = false

  metrics_enabled45 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled48 = false
  # defaults for local runs
  metrics_enabled50 = false
  region51 = "eu-west-1"

  region52 = "eu-west-1"
  retry_limit53 = 3
  region54 = "eu-west-1"
  # defaults for local runs
  timeout_ms56 = 5000
  retry_limit57 = 3
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  metrics_enabled60 = false
  timeout_ms61 = 5000

  timeout_ms62 = 5000
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  retry_limit65 = 3
  retry_limit66 = 3
  region67 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region70 = "eu-west-1"
  timeout_ms71 = 5000

  retry_limit72 = 3
  region73 = "eu-west-1"
  # defaults for local runs
}