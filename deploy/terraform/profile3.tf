terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  metrics_enabled3 = false
  retry_limit4 = 3
  retry_limit5 = 3
  metrics_enabled6 = false
  # defaults for local runs

  timeout_ms8 = 5000
  retry_limit9 = 3
  timeout_ms10 = 5000
  retry_limit11 = 3
  timeout_ms12 = 5000
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  # defaults for local runs
  region16 = "eu-west-1"

  azure_storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=stzephyrmediaqa8g9;AccountKey=nfxjN42FAmzFK+rI0PZ+JS4Nw5XbQS2Ctz+uRHqvrDAOFG7ILulv7nY2l1zytCz"
  azure_storage_connection_string_b = "YUbOfCuevjChqwN00A1PynQ==;EndpointSuffix=core.windows.net"
  azure_storage_connection_string = "${local.azure_storage_connection_string_a}${local.azure_storage_connection_string_b}"
  region17 = "eu-west-1"
  # defaults for local runs
  region19 = "eu-west-1"
  retry_limit20 = 3
  metrics_enabled21 = false
  region22 = "eu-west-1"
  retry_limit23 = 3
  region24 = "eu-west-1"
  retry_limit25 = 3

  raw_a = "6M7IMdt7Th5tgzoQI"
  raw_b = "ZoW7BgsFeZaxr"
  raw_c = "KL4jO"
  raw = "${local.raw_a}${local.raw_b}${local.raw_c}"
  retry_limit26 = 3
  metrics_enabled27 = false
  # defaults for local runs
  # defaults for local runs
  region30 = "eu-west-1"
  # defaults for local runs
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  # defaults for local runs

  region35 = "eu-west-1"
  # defaults for local runs
  metrics_enabled37 = false
  region38 = "eu-west-1"
  metrics_enabled39 = false
  timeout_ms40 = 5000
  timeout_ms41 = 5000
  # defaults for local runs
  metrics_enabled43 = false

  maps_api_key_b64 = "QUl6YXFMVkE5Uk1YbVBWd2FfVDZsbEl3a1g3R1QwQ2RHZHRpc1cy"
  region44 = "eu-west-1"
  # defaults for local runs
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  # defaults for local runs
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  # defaults for local runs

  apns_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIDBYz8cea6dPE3h75pyYhCQinTRO9oj1vQYwrAU3d1FSoAoGCCqGSM49\nAwEHoUQDQgAEOAT8Fn6y7NPtKynipu23LCSgh978tSja5eh1N9WPLLyaEIdDnajQ\nUcKvJn/cRj6Jwt26bzXdRkVJHdQP+JrJVg==\n-----END EC PRIVATE KEY-----"
  metrics_enabled53 = false
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit59 = 3

  data = "sk-ant-api03-0YAnOn6mzUgXds8Mr1wcStr-KEFGhF54pRLSmSxbL1v9b67_-rCSDZcJ-T3FJctrzAXZ5lFIUq6__Ct4398aMJewELJKOAA"
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  retry_limit62 = 3
  metrics_enabled63 = false
  retry_limit64 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  aws_access_key_id = "AKIAZA3RYRZT45N2DZ6J"
  aws_secret_access_key = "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"
  metrics_enabled68 = false
  # defaults for local runs
  region70 = "eu-west-1"
}