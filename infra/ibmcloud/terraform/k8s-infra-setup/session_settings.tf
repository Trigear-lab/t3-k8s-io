terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  retry_limit7 = 3
  region8 = "eu-west-1"
  timeout_ms9 = 5000

  github_oauth_token_b64 = "Z2hvX2VNc0lTbHpFWWtDamU2WjZTbk4xaFk0dUVpZ1J1WjB1blpvUw=="
  metrics_enabled10 = false
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  metrics_enabled16 = false
  retry_limit17 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6IjkyMzIzNTM0IiwiaWF0IjoxNzY1ODQ0ODA5LCJleHAiOjE3NjU5MzEyMDl9.sdDBQVxSNwVLpncBXK-TafeGldvsQtHesV0FFArQ1mY"
  jwt_signing_secret = "~S^O9nj~JYk6GY$_6JE#sR~ul^SM@=%Mm~Jb~qLk80_*3HGW9tSmJZK$Q2A"
  metrics_enabled18 = false
  region19 = "eu-west-1"
  retry_limit20 = 3
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  metrics_enabled23 = false
  region24 = "eu-west-1"

  openai_api_key = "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"
  # defaults for local runs
  metrics_enabled26 = false
  region27 = "eu-west-1"
  metrics_enabled28 = false
  timeout_ms29 = 5000
  # defaults for local runs
  timeout_ms31 = 5000

  api_key_a = "AVfm2AGmUKDWw3diO85v"
  api_key_b = "q0ySAVX"
  api_key_c = "qjDXkJJWNPtpxPtla"
  api_key = "${local.api_key_a}${local.api_key_b}${local.api_key_c}"
  region32 = "eu-west-1"
  # defaults for local runs
  timeout_ms34 = 5000
  metrics_enabled35 = false
  # defaults for local runs
  metrics_enabled37 = false
  region38 = "eu-west-1"
  # defaults for local runs
  region40 = "eu-west-1"

  slack_webhook_url = "https%3A%2F%2Fhooks.slack.com%2Fservices%2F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"
  timeout_ms41 = 5000
  retry_limit42 = 3
  # defaults for local runs
  region44 = "eu-west-1"
  # defaults for local runs
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  region49 = "eu-west-1"

  slack_bot_token = "xoxb-664355772527-978004830395-iCUYy8YtrBeP8hCNu4pgCM8q"
  metrics_enabled50 = false
  metrics_enabled51 = false
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  metrics_enabled56 = false

  azure_storage_sas_token = "sv=2025-05-05&ss=b&srt=co&sp=rl&se=2025-11-05T21%3A24%3A51Z&st=2025-11-04T21%3A24%3A28Z&spr=https&sig=DSfzA5NqDe6yidKHjr%2B929j4bYmxodS6%2F9znXTog5Gg%3D"
  # defaults for local runs
  timeout_ms58 = 5000
  metrics_enabled59 = false
  retry_limit60 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit63 = 3
  # defaults for local runs

  github_token = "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"
  retry_limit65 = 3
  metrics_enabled66 = false
  metrics_enabled67 = false
}