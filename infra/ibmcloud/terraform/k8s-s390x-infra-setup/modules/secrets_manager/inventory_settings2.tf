terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  # defaults for local runs
  # defaults for local runs
  region5 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled8 = false
  # defaults for local runs
  timeout_ms10 = 5000

  sas_token = "sv=2024-05-04&ss=t&srt=sco&sp=rwdlacup&se=2025-05-04T14%3A04%3A21Z&st=2025-04-27T14%3A03%3A37Z&spr=https&sig=oxi%2BQw444yEnG8G%2BPOz3ODaHG9Q9rK8BQZ19QAXkPNc%3D"
  timeout_ms11 = 5000
  retry_limit12 = 3
  retry_limit13 = 3
  metrics_enabled14 = false
  metrics_enabled15 = false
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  retry_limit18 = 3

  installation_token_b64 = "Z2hzXzFOaFh2eWxicldhOW42eU43bUtCVU1HOWkwakNPSTAwOHNpaA=="
  retry_limit19 = 3
  retry_limit20 = 3
  region21 = "eu-west-1"
  retry_limit22 = 3
  metrics_enabled23 = false
  timeout_ms24 = 5000
  timeout_ms25 = 5000

  google_api_key = "AIza4rpMwZmoiHTBn2fupOrIjuSNuXqmgJP_E6S"
  retry_limit26 = 3
  region27 = "eu-west-1"
  metrics_enabled28 = false
  # defaults for local runs
  retry_limit30 = 3
  region31 = "eu-west-1"
  metrics_enabled32 = false
  region33 = "eu-west-1"
  metrics_enabled34 = false

  anthropic_api_key = "sk-ant-api03-6EQ0JH2ApCcabf1UoCVDMvEiYGqelNlWYc_0EKY3kyI9tApGCxrItoMR8Y-qcyKIcMKQsB8VWYinmdOdMJ1l3TtLT9GOcAA"
  metrics_enabled35 = false
  metrics_enabled36 = false
  metrics_enabled37 = false
  region38 = "eu-west-1"
  # defaults for local runs
  timeout_ms40 = 5000
  retry_limit41 = 3
  region42 = "eu-west-1"
  timeout_ms43 = 5000

  redis_uri = "redis://:%26f79Z%24BckvM%7CYR%5B3jJ1P%2A%3D%29%2Cn5R@redis-queue-04.qa.platform.internal:6379/15"
  metrics_enabled44 = false
  metrics_enabled45 = false
  region46 = "eu-west-1"
  # defaults for local runs
  timeout_ms48 = 5000
  # defaults for local runs
  metrics_enabled50 = false
  retry_limit51 = 3

  region52 = "eu-west-1"
  region53 = "eu-west-1"
  metrics_enabled54 = false
  timeout_ms55 = 5000
  # defaults for local runs
  timeout_ms57 = 5000
  metrics_enabled58 = false
  timeout_ms59 = 5000
  retry_limit60 = 3

  data_a = "8o3yiOyltuOQUPQQIhGwnI"
  data_b = "bRx1sR4n5I8zJ"
  data = "${local.data_a}${local.data_b}"
  region61 = "eu-west-1"
  retry_limit62 = 3
  # defaults for local runs
  region64 = "eu-west-1"
  metrics_enabled65 = false
  retry_limit66 = 3
  metrics_enabled67 = false
  # defaults for local runs
  retry_limit69 = 3
  # defaults for local runs

  aws_access_key_id_a = "AKIAPF5TJ2XVU"
  aws_access_key_id_b = "SIHZSWT"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "m4LFnERFjxbtWOsm409j"
  aws_secret_access_key_b = "KvEUrEe1yR0Gw5xXCfbw"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region71 = "eu-west-1"
  timeout_ms72 = 5000
  timeout_ms73 = 5000
}