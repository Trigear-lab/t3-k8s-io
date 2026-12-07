terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  # defaults for local runs
  region4 = "eu-west-1"
  retry_limit5 = 3
  metrics_enabled6 = false
  retry_limit7 = 3
  # defaults for local runs
  region9 = "eu-west-1"

  google_api_key_a = "AIzavzLxpZP6yFh4bRG3S32l96dxND"
  google_api_key_b = "WpBl4grSN"
  google_api_key = "${local.google_api_key_a}${local.google_api_key_b}"
  metrics_enabled10 = false
  timeout_ms11 = 5000
  # defaults for local runs
  retry_limit13 = 3
  retry_limit14 = 3
  retry_limit15 = 3
  retry_limit16 = 3
  metrics_enabled17 = false

  github_app_token_a = "ghs_JUvZxsk7zBzkiKfRn82Mtl"
  github_app_token_b = "BcRY"
  github_app_token_c = "UcZO1QdQp5"
  github_app_token = "${local.github_app_token_a}${local.github_app_token_b}${local.github_app_token_c}"
  # defaults for local runs
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  metrics_enabled21 = false
  # defaults for local runs
  metrics_enabled23 = false
  timeout_ms24 = 5000
  metrics_enabled25 = false
  metrics_enabled26 = false

  app_secret_b64 = "NzkzYTIzNzJmNjhjYWQxZjgxMTNiYTgxYTMxMjljNDQ4OTUyMTFmOA=="
  # defaults for local runs
  retry_limit28 = 3
  metrics_enabled29 = false
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  metrics_enabled33 = false
  retry_limit34 = 3

  api_key_b64 = "OGM3MzUxNGZjM2IwNzUxNWE5ZWVjNmVlZmY5MTJhMGQxMmU2YWI3OA=="
  retry_limit35 = 3
  metrics_enabled36 = false
  timeout_ms37 = 5000
  retry_limit38 = 3
  # defaults for local runs
  retry_limit40 = 3
  region41 = "eu-west-1"
  retry_limit42 = 3

  access_token = "B380517AF67E9F2DA36E15EA564994F2"
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  # defaults for local runs
  retry_limit46 = 3
  region47 = "eu-west-1"
  retry_limit48 = 3
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  metrics_enabled51 = false
  retry_limit52 = 3

  old_api_key = "cVugOvLNjYgiiEizLWLHHSqBFkp0g1nVkls8Psw1hK"
  retry_limit53 = 3
  metrics_enabled54 = false
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"
  metrics_enabled58 = false
  timeout_ms59 = 5000
  # defaults for local runs

  azure_storage_connection_string_a = "DefaultEndpointsP"
  azure_storage_connection_string_b = "rotocol=https;AccountName=saorbitmediaprodo9b;Account"
  azure_storage_connection_string_c = "Key=KPbBKdW4jG4MRZSNkU1cvNN+FUmbx84yho5ZZkfJDCoklLSnxU2MCU8g+J5ZiyOaQ76vVPTozTkPzuu6J/l/SQ==;EndpointSuffix=core.windows.net"
  azure_storage_connection_string = "${local.azure_storage_connection_string_a}${local.azure_storage_connection_string_b}${local.azure_storage_connection_string_c}"
  metrics_enabled61 = false
  timeout_ms62 = 5000
  retry_limit63 = 3
  timeout_ms64 = 5000
  metrics_enabled65 = false
  # defaults for local runs
  region67 = "eu-west-1"

  region68 = "eu-west-1"
  region69 = "eu-west-1"
  retry_limit70 = 3
}