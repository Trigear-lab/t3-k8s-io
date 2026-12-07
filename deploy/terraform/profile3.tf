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

  azure_sas_a = "sv=2021-04-10&ss=bf&srt=co&sp=rwdlac&"
  azure_sas_b = "se=2022-03-06T05%3A16%3A56Z&st=2022-03-05T05%3A16%3A35Z&spr=https&sig=O8mhYj7SUjeSz%2BkoWA50pMUpJnJwqnmIJQHyxJ6v%2"
  azure_sas_c = "Bdg%3D"
  azure_sas = "${local.azure_sas_a}${local.azure_sas_b}${local.azure_sas_c}"
  region35 = "eu-west-1"
  # defaults for local runs
  metrics_enabled37 = false
  region38 = "eu-west-1"
  metrics_enabled39 = false
  timeout_ms40 = 5000
  timeout_ms41 = 5000
  # defaults for local runs
  metrics_enabled43 = false

  region44 = "eu-west-1"
  # defaults for local runs
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  # defaults for local runs
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  # defaults for local runs

  metrics_enabled53 = false
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit59 = 3

  region60 = "eu-west-1"
  timeout_ms61 = 5000
  retry_limit62 = 3
  metrics_enabled63 = false
  retry_limit64 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  metrics_enabled68 = false
  # defaults for local runs
  region70 = "eu-west-1"
}