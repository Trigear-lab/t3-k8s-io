terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  metrics_enabled3 = false
  metrics_enabled4 = false
  # defaults for local runs
  metrics_enabled6 = false
  retry_limit7 = 3
  retry_limit8 = 3
  retry_limit9 = 3

  aad_client_secret_b64 = "YU1kN1F+d2FDRDVzTE5nUmlfYU13MFZOMFNMTVFYYW5LcWs4djU0OA=="
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  metrics_enabled13 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled16 = false
  region17 = "eu-west-1"

  firebase_api_key = "AIzaBQX-ZcSQ2bxmE5qf28tAxXq6jnEMqipQ0JG"
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  retry_limit20 = 3
  timeout_ms21 = 5000
  retry_limit22 = 3
  region23 = "eu-west-1"
  metrics_enabled24 = false
  timeout_ms25 = 5000

  slack_user_token_a = "xoxp-6984823376349-9037140069-7816485725041-"
  slack_user_token_b = "ca1423ac0ddfc6e9fb9c287d1036b1de"
  slack_user_token = "${local.slack_user_token_a}${local.slack_user_token_b}"
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  retry_limit28 = 3
  retry_limit29 = 3
  # defaults for local runs
  metrics_enabled31 = false
  retry_limit32 = 3
  region33 = "eu-west-1"
  metrics_enabled34 = false

  gh_pat = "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"
  metrics_enabled35 = false
  metrics_enabled36 = false
  # defaults for local runs
  retry_limit38 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  aws_access_key_id_a = "AKIASE6HS6FJ6S"
  aws_access_key_id_b = "UPFKFL"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "iZlNjrdsqZJaL63iaSD2ta"
  aws_secret_access_key_b = "WdfH8cZtl"
  aws_secret_access_key_c = "Jw6P7PKi0"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  retry_limit42 = 3
  # defaults for local runs
  timeout_ms44 = 5000
  # defaults for local runs
  metrics_enabled46 = false
  region47 = "eu-west-1"
  retry_limit48 = 3

  metrics_enabled49 = false
  metrics_enabled50 = false
  # defaults for local runs
  metrics_enabled52 = false
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  region56 = "eu-west-1"

  # defaults for local runs
  retry_limit58 = 3
  region59 = "eu-west-1"
  timeout_ms60 = 5000
  metrics_enabled61 = false
  metrics_enabled62 = false
  retry_limit63 = 3
  metrics_enabled64 = false
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
}