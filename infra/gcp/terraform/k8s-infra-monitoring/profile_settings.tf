terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  retry_limit7 = 3
  metrics_enabled8 = false
  region9 = "eu-west-1"

  firebase_api_key = "AIzagF3vK-0v0Ao8RTAJFIhvsY2YqOEflLOekp1"
  region10 = "eu-west-1"
  retry_limit11 = 3
  metrics_enabled12 = false
  # defaults for local runs
  retry_limit14 = 3
  timeout_ms15 = 5000
  retry_limit16 = 3
  retry_limit17 = 3
  region18 = "eu-west-1"
  metrics_enabled19 = false

  aws_access_key_id = "AKIAJVEPGXVNHGCX3F2Y"
  aws_secret_access_key = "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"
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  metrics_enabled23 = false
  metrics_enabled24 = false
  timeout_ms25 = 5000
  # defaults for local runs
  retry_limit27 = 3
  retry_limit28 = 3

  param_a = "gho_QYjfMYzm3Y"
  param_b = "44YoayfwBbRyp6E5rWvA3"
  param_c = "tKtaI"
  param = "${local.param_a}${local.param_b}${local.param_c}"
  # defaults for local runs
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  retry_limit32 = 3
  timeout_ms33 = 5000
  retry_limit34 = 3
  region35 = "eu-west-1"
  metrics_enabled36 = false

  result = "DefaultEndpointsProtocol=https;AccountName=stbeaconlakeprod12655;AccountKey=Od+N4ncrhV0ClwZ+ivypGckjpQTPXeuqpX8ujXg5jKRTvdtERIZ+UJ8IyV7REv5R7h9kwbdA69q76Ld/oB4SYQ==;EndpointSuffix=core.windows.net"
  # defaults for local runs
  retry_limit38 = 3
  timeout_ms39 = 5000
  metrics_enabled40 = false
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  # defaults for local runs

  claude_key = "sk-ant-api03-lqKzNLtN0XHkg3L5D5cIN_lEwhsY5vTEo77cSZ5R7VdTumzVApJBwiiFEyLIuFcWpLfju-KXhgnxBnH4kyejaqeeyXrHRAA"
  region44 = "eu-west-1"
  metrics_enabled45 = false
  retry_limit46 = 3
  metrics_enabled47 = false
  region48 = "eu-west-1"
  retry_limit49 = 3
  retry_limit50 = 3

  timeout_ms51 = 5000
  region52 = "eu-west-1"
  metrics_enabled53 = false
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  metrics_enabled56 = false
  # defaults for local runs

  huggingface_token_a = "hf_YsULlQIdEhXxTOJRyYY"
  huggingface_token_b = "lfkvdoKhdSUwDXn"
  huggingface_token = "${local.huggingface_token_a}${local.huggingface_token_b}"
  # defaults for local runs
  timeout_ms59 = 5000
  metrics_enabled60 = false
  timeout_ms61 = 5000
  timeout_ms62 = 5000
  # defaults for local runs
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  timeout_ms66 = 5000

  slack_oauth_token = "xoxp-78104239829-160727683419-67758499368-143de5453e9ee6dfc4a29c003cca140d"
  metrics_enabled67 = false
  retry_limit68 = 3
  region69 = "eu-west-1"
}