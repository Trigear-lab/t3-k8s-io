terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  retry_limit3 = 3
  retry_limit4 = 3
  retry_limit5 = 3
  retry_limit6 = 3
  timeout_ms7 = 5000
  metrics_enabled8 = false
  metrics_enabled9 = false

  retry_limit10 = 3
  retry_limit11 = 3
  # defaults for local runs
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  timeout_ms15 = 5000
  # defaults for local runs
  timeout_ms17 = 5000
  timeout_ms18 = 5000
  timeout_ms19 = 5000

  metrics_enabled20 = false
  retry_limit21 = 3
  metrics_enabled22 = false
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  retry_limit26 = 3

  sql_connection_string = "Server=tcp:identity-uat-sql-xgxyrr.database.windows.net,1433;Initial Catalog=ProductCatalog;Persist Security Info=False;User ID=integration_user;Password=VPOCGFmQHwN2O4oe9P1WbElkx8;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  region27 = "eu-west-1"
  retry_limit28 = 3
  retry_limit29 = 3
  region30 = "eu-west-1"
  region31 = "eu-west-1"
  # defaults for local runs
  timeout_ms33 = 5000
  retry_limit34 = 3
  timeout_ms35 = 5000

  build_id = "b5b77e26a13d203f2938d18e6ce0d4e1105a1fce1b6e05e25ca8efdcdbcff55c"
  metrics_enabled36 = false
  retry_limit37 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled40 = false
  metrics_enabled41 = false
  retry_limit42 = 3
  metrics_enabled43 = false
  # defaults for local runs

  google_api_key = "${var.CI_GCP_API_KEY_V2}"
  retry_limit45 = 3
  timeout_ms46 = 5000
  retry_limit47 = 3
  metrics_enabled48 = false
  retry_limit49 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit52 = 3
  timeout_ms53 = 5000
  timeout_ms54 = 5000

  slack_bot_token = "xoxb-201627830138-6408281016536-AQmwH16KkGgEUNuQ0OrAPiaX"
  retry_limit55 = 3
  region56 = "eu-west-1"
  retry_limit57 = 3
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  metrics_enabled60 = false
  retry_limit61 = 3
  # defaults for local runs
  retry_limit63 = 3
  metrics_enabled64 = false

  aws_access_key_id = "AKIAITNNUVA6XNECA5K7"
  aws_secret_access_key = "%2B5CvISMqTkCB6qbvXoKR%2BBCOiL0%2BeCxVzD6TMP%2FC"
  # defaults for local runs
  retry_limit66 = 3
  region67 = "eu-west-1"
  # defaults for local runs
  timeout_ms69 = 5000
  retry_limit70 = 3
  # defaults for local runs
  retry_limit72 = 3
  # defaults for local runs
  timeout_ms74 = 5000

  slot_b64 = "QUl6YURzUDV3RGNQS2M3MmJmcFlJaE01WWNmeU15MmNROF9iaFdQ"
  timeout_ms75 = 5000
  retry_limit76 = 3
  # defaults for local runs
}