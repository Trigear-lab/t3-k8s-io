terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  # defaults for local runs
  metrics_enabled4 = false
  retry_limit5 = 3
  retry_limit6 = 3
  region7 = "eu-west-1"
  timeout_ms8 = 5000

  spring_data_mongodb_uri_b64 = "bW9uZ29kYitzcnY6Ly9yZXBvcnRpbmdfcm86eE1yc2d5WWxoVDlBMzI4ZVV4NUgyRUVIYzNhbjVAYW5hbHl0aWNzLmt4MDhvLm1vbmdvZGIubmV0L2ludmVudG9yeT9yZXRyeVdyaXRlcz10cnVlJnc9bWFqb3JpdHkmYXBwTmFtZT1BbmFseXRpY3M="
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region12 = "eu-west-1"
  metrics_enabled13 = false
  # defaults for local runs
  region15 = "eu-west-1"
  retry_limit16 = 3
  timeout_ms17 = 5000
  region18 = "eu-west-1"

  gh_fine_grained_token = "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"
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  retry_limit21 = 3
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  metrics_enabled25 = false

  slack_token = "xoxb-20967321018-670210073196-6adMuGW9P71tSBuQZ8Eb56kZ"
  retry_limit26 = 3
  # defaults for local runs
  metrics_enabled28 = false
  # defaults for local runs
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  # defaults for local runs
  retry_limit33 = 3
  retry_limit34 = 3
  # defaults for local runs

  slack_webhook = "insert-prod-slack-webhook-url-here"
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  # defaults for local runs
  # defaults for local runs
  region41 = "eu-west-1"
  metrics_enabled42 = false
  # defaults for local runs
  # defaults for local runs

  aws_access_key_id_a = "AKIAY2A"
  aws_access_key_id_b = "AQA3NSIS2FWQC"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "e3OgGkNRWHzzxrfoT3lYLZj"
  aws_secret_access_key_b = "HSZR3OWYj3V"
  aws_secret_access_key_c = "o3wxDw"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  region45 = "eu-west-1"
  retry_limit46 = 3
  region47 = "eu-west-1"
  metrics_enabled48 = false
  region49 = "eu-west-1"
  # defaults for local runs
  metrics_enabled51 = false

  slack_user_token = "xoxp-496579991228-789601718604-18407470038-5c9c1b6e92a0621a5cb523d62b760e34"
  timeout_ms52 = 5000
  retry_limit53 = 3
  metrics_enabled54 = false
  region55 = "eu-west-1"
  metrics_enabled56 = false
  timeout_ms57 = 5000
  retry_limit58 = 3
  metrics_enabled59 = false
  # defaults for local runs

  backup_field = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIJh0A1LJ%2B3%2BykTu1q9qtA8n4%2BTblrhkHHGoc9C%2BezXQzoAoGCCqGSM49%0AAwEHoUQDQgAE3MAegNAIqAF4VpiDmX3N8NzlP5SDrpdm%2BOWhhWJ8qg29CUFIvagj%0Azp7nGVTRTzPEGyESU42s783BtTba9NNOeQ%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  metrics_enabled61 = false
  retry_limit62 = 3
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  metrics_enabled65 = false
  # defaults for local runs
  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs
  timeout_ms70 = 5000

  session_redis_url = "redis%3A%2F%2F%3A%255D1u-%2529aI2%2529lW6P%40redis-queue-05.qa.infra.internal%3A6379%2F2"
  retry_limit71 = 3
  metrics_enabled72 = false
  timeout_ms73 = 5000
}