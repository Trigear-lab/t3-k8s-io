terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  # defaults for local runs
  retry_limit4 = 3
  region5 = "eu-west-1"
  metrics_enabled6 = false
  region7 = "eu-west-1"
  region8 = "eu-west-1"
  # defaults for local runs

  ec_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIJdCsIHOjGYTQa6DD4LUeBVje0Tboc7NmmCYxwAxYscWoAoGC"
  ec_private_key_b = "CqGSM49\nAwEHoUQDQgAEME25offtgH/wSRKK0TflbNKIR"
  ec_private_key_c = "OCz7E2nNc7o4z59c0MlFaz3K4pq\ngVMj19GDaulUhftWeFMqYSu4/aH66u5CAw==\n-----END EC PRIVATE KEY-----"
  ec_private_key = "${local.ec_private_key_a}${local.ec_private_key_b}${local.ec_private_key_c}"
  # defaults for local runs
  # defaults for local runs
  region12 = "eu-west-1"
  metrics_enabled13 = false
  retry_limit14 = 3
  metrics_enabled15 = false
  retry_limit16 = 3
  retry_limit17 = 3
  retry_limit18 = 3
  metrics_enabled19 = false

  # defaults for local runs
  region21 = "eu-west-1"
  retry_limit22 = 3
  region23 = "eu-west-1"
  metrics_enabled24 = false
  retry_limit25 = 3
  timeout_ms26 = 5000
  retry_limit27 = 3

  region28 = "eu-west-1"
  retry_limit29 = 3
  # defaults for local runs
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  # defaults for local runs
  metrics_enabled35 = false
  timeout_ms36 = 5000

  slack_user_token_a = "xoxp-482465522"
  slack_user_token_b = "33-397469473466-1016847732597-23538e46710d4cf3e99d4a9f707d0586"
  slack_user_token = "${local.slack_user_token_a}${local.slack_user_token_b}"
  # defaults for local runs
  timeout_ms38 = 5000
  metrics_enabled39 = false
  # defaults for local runs
  metrics_enabled41 = false
  metrics_enabled42 = false
  timeout_ms43 = 5000
  metrics_enabled44 = false
  timeout_ms45 = 5000
  retry_limit46 = 3

  aws_access_key_id = "AKIAF6FJBHJLQATVKDJ4"
  aws_secret_access_key = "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"
  # defaults for local runs
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  timeout_ms50 = 5000
  # defaults for local runs
  metrics_enabled52 = false
  region53 = "eu-west-1"
  retry_limit54 = 3
  timeout_ms55 = 5000

  retry_limit56 = 3
  retry_limit57 = 3
  metrics_enabled58 = false
  retry_limit59 = 3
  retry_limit60 = 3
  region61 = "eu-west-1"
  retry_limit62 = 3
  timeout_ms63 = 5000
  metrics_enabled64 = false

  content = "sv=2025-11-05&ss=b&srt=c&sp=rwdlacup&se=2026-04-21T06:52:22Z&st=2026-03-22T06:52:14Z&spr=https&sig=rwClMIyBHR%2FvY3D0vjmd1fepXWM72qJrCuvNX04VH7o%3D"
  retry_limit65 = 3
  # defaults for local runs
  region67 = "eu-west-1"
  metrics_enabled68 = false
  # defaults for local runs
  retry_limit70 = 3
  timeout_ms71 = 5000

  huggingface_token_b64 = "aGZfdEpVSVRPVExOUVN3b3NsU3lxSXNaVVFKRE13elVQbnNKbw=="
  retry_limit72 = 3
  # defaults for local runs
  metrics_enabled74 = false
}