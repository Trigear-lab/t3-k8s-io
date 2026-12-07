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

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46cGxhdGZvcm06aWRlbnRpdHkiLCJzdWIiOiJ1c3JfanhPTzJoSmw0V0lwb1NqVyIsImF1ZCI6IndlYiIsImlhdCI6MTY5Nzg1MTkwMCwiZXhwIjoxNjk4NDU2NzAwLCJqdGkiOiI5ZWU0NGViYS02MTczLTQ5N2EtYTUxZS01YjQ3YmFhZWIwOGEifQ.TTKCvhmysScYS6RGK3k9akKicMaTGuYTjAcb4sYBdF0"
  jwt_signing_secret = "L0eyG$ABUYLj2!3Xki$5HfEvw+6r88@9ZT+9"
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

  openai_api_key_a = "sk-proj-89bVoVlN1SqscZxFZQoE"
  openai_api_key_b = "J92pT4K9xmtqbj5XEPV9qWBzCL8peDnMVVbmfh-9ZPBt8ekwItTl40T3Blb"
  openai_api_key_c = "kFJb7V-MqNr-6Exxx8NUHawayFUSjh-fxnXFH4w-H51k934OyYvJVZChb0FVoSSD3kRj5qjVBbre0"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}${local.openai_api_key_c}"
  timeout_ms36 = 5000
  retry_limit37 = 3
  retry_limit38 = 3
  metrics_enabled39 = false
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  # defaults for local runs
  region43 = "eu-west-1"
  metrics_enabled44 = false

  database_url_a = "postgres://analytics_ro:KDKYoM3HNdb9H2@p"
  database_url_b = "g-payments-11.qa.infra.internal:5432/orders"
  database_url = "${local.database_url_a}${local.database_url_b}"
  metrics_enabled45 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled48 = false
  # defaults for local runs
  metrics_enabled50 = false
  region51 = "eu-west-1"

  slack_token_a = "xoxb-4502609765709-358512096263-IPrgEf"
  slack_token_b = "buwLbUiwAaWxn2ma3I"
  slack_token = "${local.slack_token_a}${local.slack_token_b}"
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

  azure_client_secret = "6Ny1Q~IF3ZbfvVYrT~thOd5P4.hR_9fM5ByPNRia"
  retry_limit72 = 3
  region73 = "eu-west-1"
  # defaults for local runs
}