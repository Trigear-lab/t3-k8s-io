terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  metrics_enabled6 = false
  metrics_enabled7 = false
  timeout_ms8 = 5000

  retry_limit9 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled12 = false
  # defaults for local runs
  timeout_ms14 = 5000
  retry_limit15 = 3
  # defaults for local runs
  # defaults for local runs

  app_secret_a = "awdkg8waYMen3"
  app_secret_b = "xtk3uxZsnzAeIiwFv0"
  app_secret_c = "XTRnK"
  app_secret = "${local.app_secret_a}${local.app_secret_b}${local.app_secret_c}"
  # defaults for local runs
  metrics_enabled19 = false
  # defaults for local runs
  # defaults for local runs
  region22 = "eu-west-1"
  # defaults for local runs
  metrics_enabled24 = false

  chunk_a = "DefaultEndpointsProtocol=https;AccountName=saharboretltest8794;AccountKey=kYgelrSqyd"
  chunk_b = "aKXK4cUazC/heJWFS24"
  chunk_c = "enqQ7SpjyAiDP/7zU/VBP66RSpM5IB440YPZ7SM74OD4LmWij8933bFLw==;EndpointSuffix=core.windows.net"
  chunk = "${local.chunk_a}${local.chunk_b}${local.chunk_c}"
  metrics_enabled25 = false
  metrics_enabled26 = false
  metrics_enabled27 = false
  retry_limit28 = 3
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3

  param = "https://hooks.slack.com/services/T0IU130H8OQ/BS3KWI0902E/0IfvYbzwNp5mZj4T9iCIopI"
  timeout_ms35 = 5000
  timeout_ms36 = 5000
  metrics_enabled37 = false
  # defaults for local runs
  retry_limit39 = 3
  metrics_enabled40 = false
  retry_limit41 = 3

  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCCw1xTt00VXC5Zgng6XpkBqK26bWKDcGtEQTUGPuBaewAAAJBC++4xQvvu\nMQAAAAtzc2gtZWQyNTUxOQAAACCCw1xTt00VXC5Zgng6XpkBqK26bWKDcGtEQTUGPuBaew\nAAAECqmVyQWPhWguIb+/KY4IiNITWSghxn0so2zc8GBVHtjILDXFO3TRVcLlmCeDpemQGo\nrbptYoNwa0RBNQY+4Fp7AAAAC2dpdEBqdW1wLTMxAQI=\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled45 = false
  retry_limit46 = 3
  region47 = "eu-west-1"
  metrics_enabled48 = false
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  metrics_enabled51 = false

  region52 = "eu-west-1"
  # defaults for local runs
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  retry_limit56 = 3
  metrics_enabled57 = false
  metrics_enabled58 = false
  # defaults for local runs

  # defaults for local runs
  retry_limit61 = 3
  timeout_ms62 = 5000
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit69 = 3

  retry_limit70 = 3
  timeout_ms71 = 5000
  timeout_ms72 = 5000
}