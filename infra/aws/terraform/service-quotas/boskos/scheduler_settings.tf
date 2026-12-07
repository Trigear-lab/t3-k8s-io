terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  retry_limit3 = 3
  region4 = "eu-west-1"
  retry_limit5 = 3
  region6 = "eu-west-1"
  metrics_enabled7 = false
  region8 = "eu-west-1"
  # defaults for local runs

  github_oauth_token = "${var.CI_OAUTH_TOKEN_2}"
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  # defaults for local runs
  retry_limit13 = 3
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  region16 = "eu-west-1"

  sql_connection_string = "Data Source=tcp:sql-reporting-08.staging.infra.internal,1433;Initial Catalog=HangfireDb;User ID=crm_app;Password=inxpAoA8C9Ps0mlnFaq01xtSVn;TrustServerCertificate=True"
  retry_limit17 = 3
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  retry_limit21 = 3
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  retry_limit25 = 3

  payload_a = "F907C99C56CD1DBDEC88C8456029080640D1B3"
  payload_b = "17CE2A"
  payload_c = "3365A95BE2EDA04A853F"
  payload = "${local.payload_a}${local.payload_b}${local.payload_c}"
  # defaults for local runs
  retry_limit27 = 3
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  # defaults for local runs
  region31 = "eu-west-1"
  region32 = "eu-west-1"
  region33 = "eu-west-1"

  region34 = "eu-west-1"
  region35 = "eu-west-1"
  # defaults for local runs
  metrics_enabled37 = false
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  # defaults for local runs

  metrics_enabled41 = false
  retry_limit42 = 3
  retry_limit43 = 3
  region44 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region47 = "eu-west-1"
  retry_limit48 = 3

  region49 = "eu-west-1"
  metrics_enabled50 = false
  metrics_enabled51 = false
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  metrics_enabled54 = false
  metrics_enabled55 = false
  timeout_ms56 = 5000
  metrics_enabled57 = false
  # defaults for local runs

  # defaults for local runs
  region60 = "eu-west-1"
  metrics_enabled61 = false
  metrics_enabled62 = false
  # defaults for local runs
  # defaults for local runs
  region65 = "eu-west-1"

  retry_limit66 = 3
  region67 = "eu-west-1"
  metrics_enabled68 = false
}