terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  retry_limit5 = 3
  timeout_ms6 = 5000
  timeout_ms7 = 5000
  metrics_enabled8 = false

  mongo_url_a = "mongodb+srv://reporting_ro:dV%7BhI1%7"
  mongo_url_b = "Ctk0KQ%2AQip@ev"
  mongo_url_c = "ents.bi9bg.mongodb.net/?retryWrites=true&w=majority&appName=payments-api"
  mongo_url = "${local.mongo_url_a}${local.mongo_url_b}${local.mongo_url_c}"
  region9 = "eu-west-1"
  metrics_enabled10 = false
  retry_limit11 = 3
  timeout_ms12 = 5000
  # defaults for local runs
  timeout_ms14 = 5000
  # defaults for local runs

  chunk_a = "AIzaaCNBZTNXkN"
  chunk_b = "6qEUKVHBAz"
  chunk_c = "ZOqmdu1jzXtOjY2"
  chunk = "${local.chunk_a}${local.chunk_b}${local.chunk_c}"
  # defaults for local runs
  metrics_enabled17 = false
  # defaults for local runs
  metrics_enabled19 = false
  metrics_enabled20 = false
  timeout_ms21 = 5000
  metrics_enabled22 = false

  gh_fine_grained_token = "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"
  # defaults for local runs
  # defaults for local runs
  timeout_ms25 = 5000
  retry_limit26 = 3
  # defaults for local runs
  region28 = "eu-west-1"
  retry_limit29 = 3
  timeout_ms30 = 5000
  retry_limit31 = 3

  metrics_enabled32 = false
  timeout_ms33 = 5000
  retry_limit34 = 3
  region35 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit38 = 3
  retry_limit39 = 3
  timeout_ms40 = 5000

  region41 = "eu-west-1"
  retry_limit42 = 3
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  metrics_enabled45 = false
  retry_limit46 = 3
  retry_limit47 = 3
  timeout_ms48 = 5000

  # defaults for local runs
  region50 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled53 = false
  timeout_ms54 = 5000
  retry_limit55 = 3
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  timeout_ms58 = 5000

  metrics_enabled59 = false
  metrics_enabled60 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit63 = 3
  region64 = "eu-west-1"
  timeout_ms65 = 5000

  region66 = "eu-west-1"
  # defaults for local runs
  metrics_enabled68 = false
}