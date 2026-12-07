terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled8 = false
  retry_limit9 = 3

  trace_id = "795183221bfc9a7dee14abe51dd4d3867a1538da"
  region10 = "eu-west-1"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  retry_limit13 = 3
  retry_limit14 = 3
  retry_limit15 = 3
  retry_limit16 = 3

  db_url_a = "mysql://catalog_rw:wR5h6oc%5ESzwU%2Ab%26%2FfCkDFwj_%2FR4%21J@searc"
  db_url_b = "h-qa-mysql.g2ugo4xvfhht.ap-south-1.rds.amazonaws.com:3306/ledger"
  db_url = "${local.db_url_a}${local.db_url_b}"
  timeout_ms17 = 5000
  timeout_ms18 = 5000
  retry_limit19 = 3
  metrics_enabled20 = false
  retry_limit21 = 3
  # defaults for local runs
  timeout_ms23 = 5000
  retry_limit24 = 3

  gcp_api_key = "AIza6uij-yjj3vhla-HgcoFqDOcK24q2yaDDBez"
  region25 = "eu-west-1"
  # defaults for local runs
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  metrics_enabled30 = false
  retry_limit31 = 3
  # defaults for local runs

  pwd = "Dl%fNXEn7JCDCr7rC"
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  retry_limit35 = 3
  retry_limit36 = 3
  # defaults for local runs
  retry_limit38 = 3
  retry_limit39 = 3
  retry_limit40 = 3
  timeout_ms41 = 5000

  openai_api_key = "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"
  timeout_ms42 = 5000
  metrics_enabled43 = false
  region44 = "eu-west-1"
  retry_limit45 = 3
  metrics_enabled46 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  # defaults for local runs

  slack_oauth_token_a = "xoxp-1827499108-3391677958635-45762319"
  slack_oauth_token_b = "428-c1df01d11740a2d9acd07c0107b13117"
  slack_oauth_token = "${local.slack_oauth_token_a}${local.slack_oauth_token_b}"
  region52 = "eu-west-1"
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  # defaults for local runs
  retry_limit56 = 3
  timeout_ms57 = 5000
  retry_limit58 = 3

  node_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJpZGVudGl0eS1hdXRoIiwic3ViIjoiMzkzNjUzMWQtMGMzOC00M2RiLWI4ZDgtZTdkM2RiMTZjNjQzIiwiYXVkIjoiaW50ZXJuYWwtdG9vbHMiLCJpYXQiOjE2OTE5ODk5N"
  node_1_b = "jYsImV4cCI6MTY5MTk5MD"
  node_1_c = "I2Nn0.mVhHlRl-oP49tpd57zTf7lcSvYTPKheSFoHyRJKTaCA"
  node_1 = "${local.node_1_a}${local.node_1_b}${local.node_1_c}"
  node_2_a = "25UjBZ7NarqjfGX6wqv88Pypekf"
  node_2_b = "R0F4hGWBlyzsOoBScavI9zfmE"
  node_2_c = "0ftYJznyA8"
  node_2 = "${local.node_2_a}${local.node_2_b}${local.node_2_c}"
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  # defaults for local runs
  metrics_enabled64 = false
  timeout_ms65 = 5000
  region66 = "eu-west-1"
  timeout_ms67 = 5000

  storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=stledgerbackupprodrjy2;AccountKey=iQ1sPHz7o+c1ksov6dYa4XWyOodGyfI0o5JTPb/5I4lOuYiVstAY69w7Z1FPvYP0qjmkQY/3Kf96JMTL"
  storage_connection_string_b = "ZNp7bA==;EndpointSuffix=core."
  storage_connection_string_c = "windows.net"
  storage_connection_string = "${local.storage_connection_string_a}${local.storage_connection_string_b}${local.storage_connection_string_c}"
  metrics_enabled68 = false
  # defaults for local runs
  # defaults for local runs
}