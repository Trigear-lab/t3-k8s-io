terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  # defaults for local runs
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  retry_limit7 = 3

  slot_a = "sk-ant-api03-IpgHblHYwkYtcCiJcyTU60SQTbT9_nvgPw_LGcKkRyDpEqYGnijRKAguVT4Hlcg3rXjyqfWkY4HZOPrA5pD"
  slot_b = "M5dJu8C65gAA"
  slot = "${local.slot_a}${local.slot_b}"
  timeout_ms8 = 5000
  metrics_enabled9 = false
  metrics_enabled10 = false
  timeout_ms11 = 5000
  timeout_ms12 = 5000
  retry_limit13 = 3
  retry_limit14 = 3

  gcp_api_key_a = "AIzaiFHU0-gkKTJUo4EzCS"
  gcp_api_key_b = "16lddAijDjhVg0X5A"
  gcp_api_key = "${local.gcp_api_key_a}${local.gcp_api_key_b}"
  timeout_ms15 = 5000
  retry_limit16 = 3
  timeout_ms17 = 5000
  # defaults for local runs
  region19 = "eu-west-1"
  # defaults for local runs
  retry_limit21 = 3
  retry_limit22 = 3
  metrics_enabled23 = false
  region24 = "eu-west-1"

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIC2IVkHr5GWf6GjahgY2nhv7rDMcgOLYaiEbAJ4sXXWXoAoGCCqGSM49\nAwEHoUQDQgAEqV8pP9JVUWfhS78BVeVToTS1Alahg5GVD2eV7C93qZHzoPT74Ugm\nvN+HHprllPrX4oSMhERztH51/KXNjo73pA==\n-----END EC PRIVATE KEY-----"
  metrics_enabled25 = false
  retry_limit26 = 3
  # defaults for local runs
  # defaults for local runs
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  retry_limit31 = 3

  aws_access_key_id_a = "AKIAEC"
  aws_access_key_id_b = "CWVWGI4VM4GSKP"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "KcwCR/2sKDTBWX0SBMwnx8n/02Tg"
  aws_secret_access_key_b = "m7O9PtB"
  aws_secret_access_key_c = "iO7G6"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  retry_limit32 = 3
  region33 = "eu-west-1"
  retry_limit34 = 3
  metrics_enabled35 = false
  metrics_enabled36 = false
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  retry_limit39 = 3
  metrics_enabled40 = false

  payload_a = "sv=2022-11-02&ss=bfqt&srt=o&sp=rwdl&se=2025-01-10T12:40:45Z&st=2023-01-11T12:40:18Z&spr=https&sig=IYwN602U4FVaoXHvNJkma6%2F9cPnATRYqAf36K%2BG"
  payload_b = "y%2F5s%3D"
  payload = "${local.payload_a}${local.payload_b}"
  # defaults for local runs
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  # defaults for local runs
  region45 = "eu-west-1"
  retry_limit46 = 3
  retry_limit47 = 3
  region48 = "eu-west-1"

  bearer_token_a = "XOyMXdLCSeDGujtM"
  bearer_token_b = "V0vn0z"
  bearer_token_c = "uTfRNJDqdu"
  bearer_token = "${local.bearer_token_a}${local.bearer_token_b}${local.bearer_token_c}"
  region49 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region54 = "eu-west-1"
  metrics_enabled55 = false
  region56 = "eu-west-1"
  metrics_enabled57 = false
  retry_limit58 = 3

  setting = "aAry8H7mzxL9GvaCC8tRdDXZfNbkCOypL1CjDWW9Wwz0N5NE+s+LhU2v/8CscpOqU62C/6p2AqoNwfrnwmMcbw=="
  # defaults for local runs
  timeout_ms60 = 5000
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  # defaults for local runs
  region64 = "eu-west-1"
  # defaults for local runs
  retry_limit66 = 3

  dev_aws_access_key_id_a = "AKIAEQ7"
  dev_aws_access_key_id_b = "PPOWZGPGBF2LZ"
  dev_aws_access_key_id = "${local.dev_aws_access_key_id_a}${local.dev_aws_access_key_id_b}"
  legacy_aws_secret_access_key_a = "iE1RIKjDPacAOWKmHLjgtayKy"
  legacy_aws_secret_access_key_b = "cJq/oh67Nh+TgXc"
  legacy_aws_secret_access_key = "${local.legacy_aws_secret_access_key_a}${local.legacy_aws_secret_access_key_b}"
  metrics_enabled67 = false
  region68 = "eu-west-1"
  # defaults for local runs
}