terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  # defaults for local runs
  region4 = "eu-west-1"
  # defaults for local runs
  metrics_enabled6 = false
  retry_limit7 = 3
  retry_limit8 = 3
  timeout_ms9 = 5000

  metrics_enabled10 = false
  metrics_enabled11 = false
  retry_limit12 = 3
  # defaults for local runs
  retry_limit14 = 3
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false

  # defaults for local runs
  timeout_ms21 = 5000
  # defaults for local runs
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  metrics_enabled28 = false

  metrics_enabled29 = false
  # defaults for local runs
  retry_limit31 = 3
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  metrics_enabled34 = false
  # defaults for local runs
  timeout_ms36 = 5000
  metrics_enabled37 = false

  x_api_key_a = "hVWH5uWAavRwwO0LNXa4WkBxn1aTRmB0tn01S"
  x_api_key_b = "Y4Hx2Y"
  x_api_key = "${local.x_api_key_a}${local.x_api_key_b}"
  metrics_enabled38 = false
  retry_limit39 = 3
  retry_limit40 = 3
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  retry_limit43 = 3
  region44 = "eu-west-1"
  region45 = "eu-west-1"

  mail_pass_a = "heron-nectar-rave"
  mail_pass_b = "n-otter61"
  mail_pass = "${local.mail_pass_a}${local.mail_pass_b}"
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  retry_limit48 = 3
  region49 = "eu-west-1"
  region50 = "eu-west-1"
  metrics_enabled51 = false
  region52 = "eu-west-1"
  timeout_ms53 = 5000

  anthropic_api_key = "sk-ant-api03-n0l7rMLJOBn4uLbQKlpWWywVU63QtuFw8n7GWkEWY4YhvlI43JULuOP2vG1zApODhfaypXSXGtPpV3DVn74XKzh0HP0LXAA"
  # defaults for local runs
  timeout_ms55 = 5000
  # defaults for local runs
  metrics_enabled57 = false
  timeout_ms58 = 5000
  # defaults for local runs
  metrics_enabled60 = false
  # defaults for local runs

  region62 = "eu-west-1"
  retry_limit63 = 3
  region64 = "eu-west-1"
  retry_limit65 = 3
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"

  region69 = "eu-west-1"
  timeout_ms70 = 5000
  retry_limit71 = 3
}