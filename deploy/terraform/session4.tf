terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  retry_limit3 = 3
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  region8 = "eu-west-1"
  region9 = "eu-west-1"

  mysql_dsn = "mysql://catalog_rw:Q71XbzrtCMpaIngl0fwWo0Nom@mysql-shop-01.qa.platform.internal:3306/wordpress?ssl-mode=VERIFY_IDENTITY"
  timeout_ms10 = 5000
  metrics_enabled11 = false
  # defaults for local runs
  metrics_enabled13 = false
  retry_limit14 = 3
  retry_limit15 = 3
  region16 = "eu-west-1"

  blob_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=stemberapp8m;AccountKey=kxnP5cCGImLukVjwdo5YkVbqrZwLsrw07Lv+jeIftpvApsFAnevkkq1D5xNvkYGUHg8sknGVqfWPRzCh38kz1A==;EndpointSuffix=co"
  blob_connection_string_b = "re.windows.net"
  blob_connection_string = "${local.blob_connection_string_a}${local.blob_connection_string_b}"
  # defaults for local runs
  region18 = "eu-west-1"
  # defaults for local runs
  region20 = "eu-west-1"
  metrics_enabled21 = false
  # defaults for local runs
  # defaults for local runs

  s2 = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIDR+QWt/936t0Hd2w/nLbNNU8/PLqT5Ulgdat/AXdtBDoAoGCCqGSM49\nAwEHoUQDQgAE4muLMQy/8lFzOjI7JWkxHGmXfG2fBNFWnL5EJF0umjsALutynXDU\nOK4Yf6E81aspK3zdBfs8FLcRaYB3ZfJ8/g==\n-----END EC PRIVATE KEY-----"
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3
  retry_limit27 = 3
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  retry_limit30 = 3
  # defaults for local runs

  extra = "xoxb-421172982693-1283613633220-XTcPpMTZZEWRUiZjmAv4jYkD"
  region32 = "eu-west-1"
  # defaults for local runs
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  # defaults for local runs
  region37 = "eu-west-1"
  retry_limit38 = 3
  region39 = "eu-west-1"

  gh_installation_token_a = "ghs_0XR41hImQ7X2fLC"
  gh_installation_token_b = "CHEVg77SvoM9RwO3"
  gh_installation_token_c = "putU6"
  gh_installation_token = "${local.gh_installation_token_a}${local.gh_installation_token_b}${local.gh_installation_token_c}"
  timeout_ms40 = 5000
  # defaults for local runs
  region42 = "eu-west-1"
  retry_limit43 = 3
  metrics_enabled44 = false
  retry_limit45 = 3
  timeout_ms46 = 5000
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  retry_limit50 = 3
  retry_limit51 = 3
  region52 = "eu-west-1"
  retry_limit53 = 3
  region54 = "eu-west-1"

  timeout_ms55 = 5000
  retry_limit56 = 3
  # defaults for local runs
  metrics_enabled58 = false
  # defaults for local runs
  retry_limit60 = 3
  metrics_enabled61 = false
  retry_limit62 = 3
  # defaults for local runs
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
}