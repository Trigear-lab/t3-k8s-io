terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  # defaults for local runs
  metrics_enabled4 = false
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  metrics_enabled7 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46YmlsbGluZzppZGVudGl0eSIsInN1YiI6IjE0OTI2MTM5IiwiYXVkIjoiYmlsbGluZy1zZXJ2aWNlIiwiaWF0IjoxNzA5ODQxODM3LCJleHAiOjE3MDk4NDkwMzd9.rCdAg8fLWoIyMhRsxRYsPk4QLs9mGbi_C5rSLP-XVC8"
  jwt_signing_secret = "!7X49oRl~Qosg5*UvtrTemXH6l*V6@Qlpsq9@z_!e%H+k_5CM"
  metrics_enabled8 = false
  retry_limit9 = 3
  retry_limit10 = 3
  retry_limit11 = 3
  timeout_ms12 = 5000
  timeout_ms13 = 5000
  region14 = "eu-west-1"

  github_pat = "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"
  region15 = "eu-west-1"
  # defaults for local runs
  region17 = "eu-west-1"
  region18 = "eu-west-1"
  # defaults for local runs
  retry_limit20 = 3
  region21 = "eu-west-1"

  api_key_a = "15449973d0f8e674a70b45dea486"
  api_key_b = "a324e250029b"
  api_key = "${local.api_key_a}${local.api_key_b}"
  # defaults for local runs
  # defaults for local runs
  timeout_ms24 = 5000
  metrics_enabled25 = false
  region26 = "eu-west-1"
  # defaults for local runs
  region28 = "eu-west-1"
  retry_limit29 = 3
  metrics_enabled30 = false

  slack_webhook_url_a = "https://hooks.slack.com/services/TB0DM0CUKEB/BUTS5BTNVN"
  slack_webhook_url_b = "I/qdZBwLaBV2wlNR"
  slack_webhook_url_c = "erhzcjgtBf"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}${local.slack_webhook_url_c}"
  retry_limit31 = 3
  region32 = "eu-west-1"
  metrics_enabled33 = false
  metrics_enabled34 = false
  timeout_ms35 = 5000
  retry_limit36 = 3
  retry_limit37 = 3
  # defaults for local runs
  region39 = "eu-west-1"

  primary_github_pat = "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"
  region40 = "eu-west-1"
  # defaults for local runs
  retry_limit42 = 3
  retry_limit43 = 3
  region44 = "eu-west-1"
  retry_limit45 = 3
  region46 = "eu-west-1"
  retry_limit47 = 3
  timeout_ms48 = 5000

  sql_connection_string = "${var.TEST_CONNECTION_STRINGS_DEFAULT_CONNECTION_V2}"
  # defaults for local runs
  retry_limit50 = 3
  region51 = "eu-west-1"
  retry_limit52 = 3
  metrics_enabled53 = false
  metrics_enabled54 = false
  timeout_ms55 = 5000
  metrics_enabled56 = false

  webhook_secret = "47zxovs1FAwa_YMGsOrx2MhWG3uX89sk8BEjyW3FXNo"
  # defaults for local runs
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  retry_limit60 = 3
  retry_limit61 = 3
  metrics_enabled62 = false
  retry_limit63 = 3
  metrics_enabled64 = false

  aws_access_key_id_a = "AKIAIRU"
  aws_access_key_id_b = "TD6GYGRNLWDAN"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "F4l03XBSLE7RRT+V"
  aws_secret_access_key_b = "+XeyoaA11Ukt4e"
  aws_secret_access_key_c = "oTQQHAlVc+"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  region65 = "eu-west-1"
  region66 = "eu-west-1"
  region67 = "eu-west-1"
}