terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  # defaults for local runs
  metrics_enabled4 = false
  region5 = "eu-west-1"
  metrics_enabled6 = false
  # defaults for local runs
  retry_limit8 = 3
  timeout_ms9 = 5000
  region10 = "eu-west-1"

  # defaults for local runs
  timeout_ms12 = 5000
  region13 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  timeout_ms20 = 5000

  azure_client_secret = "tm.2Q~2PyCWd8pj6ioIan2z-B75H1C3r8njbaHLR"
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  # defaults for local runs
  timeout_ms25 = 5000
  retry_limit26 = 3
  timeout_ms27 = 5000
  metrics_enabled28 = false

  db_uri = "mongodb+srv://events_writer:Xy957xTiiuAnK1P4H@analytics.sdyw6.mongodb.net/?retryWrites=true&w=majority&appName=Analytics"
  metrics_enabled29 = false
  retry_limit30 = 3
  timeout_ms31 = 5000
  retry_limit32 = 3
  region33 = "eu-west-1"
  # defaults for local runs
  retry_limit35 = 3
  metrics_enabled36 = false

  openai_api_key_a = "sk-proj-4GiKo0MlJ_NjmjN7v71TqFrM02xtX3lES_6zz"
  openai_api_key_b = "EmkIINCRQ6d6ms4tWafHW7Je0lNs73HROftr3T3BlbkFJF1ewdJrNC7T6uVQRrEqm4jRnE88ToMdo5Nn9p7F1cZw_ZH8ByUG"
  openai_api_key_c = "5WrPOX9gEqNuCHP5gLyTggL"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}${local.openai_api_key_c}"
  metrics_enabled37 = false
  metrics_enabled38 = false
  region39 = "eu-west-1"
  metrics_enabled40 = false
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  # defaults for local runs

  region44 = "eu-west-1"
  metrics_enabled45 = false
  timeout_ms46 = 5000
  retry_limit47 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms50 = 5000
  timeout_ms51 = 5000

  metrics_enabled52 = false
  metrics_enabled53 = false
  # defaults for local runs
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  metrics_enabled57 = false
  metrics_enabled58 = false
  # defaults for local runs
  retry_limit60 = 3
  retry_limit61 = 3

  metrics_enabled62 = false
  timeout_ms63 = 5000
  # defaults for local runs
  metrics_enabled65 = false
  metrics_enabled66 = false
  region67 = "eu-west-1"
  # defaults for local runs
  metrics_enabled69 = false
  metrics_enabled70 = false
  retry_limit71 = 3

  timeout_ms72 = 5000
  timeout_ms73 = 5000
  # defaults for local runs
}