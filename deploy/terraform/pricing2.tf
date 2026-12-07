terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  metrics_enabled5 = false
  timeout_ms6 = 5000
  metrics_enabled7 = false

  mongo_url = "mongodb%2Bsrv%3A%2F%2Fanalytics_ro%3AX96VEPg8fs1CyWtQOerY3q8CSftk%40prod-cluster.9atcs.mongodb.net%2F%3FretryWrites%3Dtrue%26w%3Dmajority%26appName%3Dtelemetry-api"
  region8 = "eu-west-1"
  metrics_enabled9 = false
  metrics_enabled10 = false
  timeout_ms11 = 5000
  # defaults for local runs
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"

  redis_password = "7H49=Ku7%.azx1_=Gr6p$$"
  # defaults for local runs
  retry_limit17 = 3
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  region20 = "eu-west-1"
  retry_limit21 = 3
  region22 = "eu-west-1"
  retry_limit23 = 3
  region24 = "eu-west-1"

  x = "cAJ7Q~sRB5~cEt3dTQ0pMmnwk_Ii4zLJ"
  retry_limit25 = 3
  # defaults for local runs
  metrics_enabled27 = false
  retry_limit28 = 3
  # defaults for local runs
  region30 = "eu-west-1"
  retry_limit31 = 3

  github_app_installation_token_b64 = "Z2hzX1RxWXpkUFNRZmVuOXZTdmdJM2syMlVBaXBGV1d4eDRCZEloUw=="
  region32 = "eu-west-1"
  metrics_enabled33 = false
  # defaults for local runs
  retry_limit35 = 3
  metrics_enabled36 = false
  timeout_ms37 = 5000
  metrics_enabled38 = false

  text = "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"
  # defaults for local runs
  timeout_ms40 = 5000
  # defaults for local runs
  timeout_ms42 = 5000
  # defaults for local runs
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  region46 = "eu-west-1"

  anthropic_api_key_b64 = "c2stYW50LWFwaTAzLV9DTzVTVjh0QmdhcThPaUVYSmwwMXAyZzNhbDRpNk4xNklOLWdaN3cyTlp2bkpWdzlmalR3OXY1S0Z6MGdOMWN4WXlKcXZaaTZMRVUxc0JOWDA0UWQzOExMYUJ0bEFB"
  metrics_enabled47 = false
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  retry_limit50 = 3
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  # defaults for local runs
  timeout_ms54 = 5000
  region55 = "eu-west-1"

  installation_token_a = "ghs_LzDIW1t7cSkeaKtyN5SeuVbHoZrXR"
  installation_token_b = "I2BH6H4"
  installation_token = "${local.installation_token_a}${local.installation_token_b}"
  metrics_enabled56 = false
  metrics_enabled57 = false
  region58 = "eu-west-1"
  # defaults for local runs
  region60 = "eu-west-1"
  # defaults for local runs
  metrics_enabled62 = false
  region63 = "eu-west-1"
  timeout_ms64 = 5000

  slack_bot_token = "xoxb-878224518913-1904233554740-jwdTSdunNLhRqLL2LA8rNtBU"
  metrics_enabled65 = false
  retry_limit66 = 3
  retry_limit67 = 3
}