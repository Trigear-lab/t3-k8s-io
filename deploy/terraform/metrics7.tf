terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  # defaults for local runs
  retry_limit8 = 3
  timeout_ms9 = 5000

  slack_webhook = "https://hooks.slack.com/services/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"
  retry_limit10 = 3
  # defaults for local runs
  metrics_enabled12 = false
  # defaults for local runs
  metrics_enabled14 = false
  retry_limit15 = 3
  retry_limit16 = 3

  slack_api_token = "xoxb-1151271116781-7152194929887-QVYkGqD63eUJ8dedelzu5aCl"
  timeout_ms17 = 5000
  metrics_enabled18 = false
  timeout_ms19 = 5000
  # defaults for local runs
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  webhook_secret = "A53CE7B06E1F8EE5034BFDF503D0EDD9"
  metrics_enabled26 = false
  retry_limit27 = 3
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  retry_limit30 = 3
  region31 = "eu-west-1"
  retry_limit32 = 3
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  timeout_ms35 = 5000

  github_token = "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"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region39 = "eu-west-1"
  region40 = "eu-west-1"
  metrics_enabled41 = false
  metrics_enabled42 = false
  # defaults for local runs
  retry_limit44 = 3
  retry_limit45 = 3

  metrics_enabled46 = false
  metrics_enabled47 = false
  retry_limit48 = 3
  # defaults for local runs
  metrics_enabled50 = false
  # defaults for local runs
  retry_limit52 = 3
  timeout_ms53 = 5000
  # defaults for local runs
  # defaults for local runs

  rq_redis_url_a = "rediss://:ZV%5BdO%3F4Ug%2665LkDY"
  rq_redis_url_b = "ObC_k_Gp4EZ9@redis-feature"
  rq_redis_url_c = "-flags-02.dev.infra.internal:6379"
  rq_redis_url = "${local.rq_redis_url_a}${local.rq_redis_url_b}${local.rq_redis_url_c}"
  # defaults for local runs
  retry_limit57 = 3
  metrics_enabled58 = false
  metrics_enabled59 = false
  retry_limit60 = 3
  retry_limit61 = 3
  metrics_enabled62 = false

  timeout_ms63 = 5000
  # defaults for local runs
  retry_limit65 = 3
  region66 = "eu-west-1"
  retry_limit67 = 3
  region68 = "eu-west-1"
  timeout_ms69 = 5000

  metrics_enabled70 = false
  # defaults for local runs
  retry_limit72 = 3
}