terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  retry_limit3 = 3
  metrics_enabled4 = false
  # defaults for local runs
  region6 = "eu-west-1"
  retry_limit7 = 3
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  retry_limit10 = 3

  param_1 = "AKIAYY7LX7P7IJ7Q3ZDK"
  param_2 = "mvrrqa5mZzsW/Vl4CbdMlmelbKFjI+PWqDYU/f4M"
  timeout_ms11 = 5000
  # defaults for local runs
  metrics_enabled13 = false
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  region16 = "eu-west-1"
  timeout_ms17 = 5000

  mssql_connection_a = "Data Source=sql-portal-01.uat.platform.internal;Initial Catalog=Inventory;User ID=svc"
  mssql_connection_b = "_orders;Password=tg2Ov6BEgOdv6CnD;"
  mssql_connection = "${local.mssql_connection_a}${local.mssql_connection_b}"
  metrics_enabled18 = false
  timeout_ms19 = 5000
  metrics_enabled20 = false
  retry_limit21 = 3
  metrics_enabled22 = false
  timeout_ms23 = 5000
  metrics_enabled24 = false
  # defaults for local runs

  param_a = "ofHmTENdvpGz+neOG0OLL/WqleVEJP/W6uNA5x5TlhphR"
  param_b = "w+js4koeBml/aMGNn2ZKBus4sRW3Ac"
  param_c = "oU8aUOO+rsw=="
  param = "${local.param_a}${local.param_b}${local.param_c}"
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  metrics_enabled28 = false
  # defaults for local runs
  region30 = "eu-west-1"
  # defaults for local runs
  metrics_enabled32 = false
  timeout_ms33 = 5000
  timeout_ms34 = 5000

  arg0_a = "sk-proj-CRimGBEGNulcLdbyB3f9RBirojP2rJI-7Jo6i-03tKVDgYbgQGme4nWUO_eFJ1aU7ODy4xr5S"
  arg0_b = "lT3BlbkFJ_GkMcLVl4sB7TPEYlTzjg9rhbtaCwpITlucTas2QikS4-pqj2ogfA7EjhSbOfIaVJ-6bMM228t"
  arg0 = "${local.arg0_a}${local.arg0_b}"
  retry_limit35 = 3
  metrics_enabled36 = false
  # defaults for local runs
  # defaults for local runs
  region39 = "eu-west-1"
  metrics_enabled40 = false
  timeout_ms41 = 5000
  # defaults for local runs
  retry_limit43 = 3

  api_key = "3KJo0XbwzhWy1vEmOLQB9Mzg3o00Ufue87t"
  region44 = "eu-west-1"
  metrics_enabled45 = false
  retry_limit46 = 3
  region47 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region51 = "eu-west-1"

  azure_storage_access_key_a = "Jlp8srZ7i2gLPtK7uxdgb"
  azure_storage_access_key_b = "0HaPj09UJ5Fr3lyx+CfUnbGBx/qRHt9dXlOge486xYELDUdm99E9WhtOQ/HmqVNMA=="
  azure_storage_access_key = "${local.azure_storage_access_key_a}${local.azure_storage_access_key_b}"
  region52 = "eu-west-1"
  timeout_ms53 = 5000
  # defaults for local runs
  # defaults for local runs
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  region59 = "eu-west-1"
  # defaults for local runs

  blob = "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"
  retry_limit61 = 3
  metrics_enabled62 = false
  region63 = "eu-west-1"
  metrics_enabled64 = false
  metrics_enabled65 = false
  retry_limit66 = 3
  # defaults for local runs
  retry_limit68 = 3
  region69 = "eu-west-1"

  payload_b64 = "V2FsbnV0UXVpbGwwMjkyQA=="
  timeout_ms70 = 5000
  # defaults for local runs
  # defaults for local runs
}