terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit4 = 3
  metrics_enabled5 = false
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  timeout_ms8 = 5000
  retry_limit9 = 3

  atlas_uri = "mongodb+srv://api_user:Dtm1c190cBbZxq@core.3yr69.mongodb.net/identity?retryWrites=true&w=majority&appName=content-api"
  # defaults for local runs
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  retry_limit15 = 3
  timeout_ms16 = 5000
  retry_limit17 = 3

  # defaults for local runs
  region19 = "eu-west-1"
  # defaults for local runs
  timeout_ms21 = 5000
  retry_limit22 = 3
  # defaults for local runs
  # defaults for local runs

  result_b64 = "c2h3eSQlek8kWjQhKnRCb2tfJVB5"
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  metrics_enabled27 = false
  # defaults for local runs
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  retry_limit33 = 3
  timeout_ms34 = 5000

  claude_api_key_a = "sk-ant-api03-_7Il141kgPQEwK0tTxMh2kynj3AbmUhWvMLSsX2Kv-kJCxCh24FKGv9Eg7Hdr"
  claude_api_key_b = "aybdHT2rb4WYdBMrgROxGnWTuDPqdm0IAA"
  claude_api_key = "${local.claude_api_key_a}${local.claude_api_key_b}"
  region35 = "eu-west-1"
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  metrics_enabled38 = false
  # defaults for local runs
  timeout_ms40 = 5000
  timeout_ms41 = 5000
  # defaults for local runs

  ci_aws_access_key_id_a = "AKIARHW77L7PN"
  ci_aws_access_key_id_b = "KEIDSVG"
  ci_aws_access_key_id = "${local.ci_aws_access_key_id_a}${local.ci_aws_access_key_id_b}"
  default_aws_secret_access_key_a = "bWfbQzVuhcUkGqrz/DQEbX4Vt"
  default_aws_secret_access_key_b = "JNtk9cuf"
  default_aws_secret_access_key_c = "UjdMRcC"
  default_aws_secret_access_key = "${local.default_aws_secret_access_key_a}${local.default_aws_secret_access_key_b}${local.default_aws_secret_access_key_c}"
  retry_limit43 = 3
  timeout_ms44 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled47 = false
  region48 = "eu-west-1"
  region49 = "eu-west-1"
  retry_limit50 = 3

  region51 = "eu-west-1"
  timeout_ms52 = 5000
  metrics_enabled53 = false
  metrics_enabled54 = false
  timeout_ms55 = 5000
  retry_limit56 = 3
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  region62 = "eu-west-1"
  # defaults for local runs
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  # defaults for local runs
  region67 = "eu-west-1"
  timeout_ms68 = 5000
  # defaults for local runs

  region70 = "eu-west-1"
  retry_limit71 = 3
  retry_limit72 = 3
}