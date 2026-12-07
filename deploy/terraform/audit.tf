terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  retry_limit5 = 3
  timeout_ms6 = 5000
  retry_limit7 = 3
  region8 = "eu-west-1"

  connection_strings_default_connection_a = "Data Source=tcp:sql"
  connection_strings_default_connection_b = "-portal-05.prod.infra.internal,1433;Initial Catalog=Inventory;U"
  connection_strings_default_connection_c = "ser ID=svc_orders;Password=:[YOGb8TonV@,"
  connection_strings_default_connection = "${local.connection_strings_default_connection_a}${local.connection_strings_default_connection_b}${local.connection_strings_default_connection_c}"
  timeout_ms9 = 5000
  # defaults for local runs
  region11 = "eu-west-1"
  metrics_enabled12 = false
  retry_limit13 = 3
  timeout_ms14 = 5000
  retry_limit15 = 3
  retry_limit16 = 3

  slack_user_token_a = "xoxp-7229136660164-10421000637-578568"
  slack_user_token_b = "113761-cbdc7f6d08c698131"
  slack_user_token_c = "3e4da5ff8482c7c"
  slack_user_token = "${local.slack_user_token_a}${local.slack_user_token_b}${local.slack_user_token_c}"
  timeout_ms17 = 5000
  retry_limit18 = 3
  region19 = "eu-west-1"
  metrics_enabled20 = false
  region21 = "eu-west-1"
  retry_limit22 = 3
  retry_limit23 = 3
  timeout_ms24 = 5000
  metrics_enabled25 = false
  retry_limit26 = 3

  retry_limit27 = 3
  retry_limit28 = 3
  # defaults for local runs
  retry_limit30 = 3
  # defaults for local runs
  metrics_enabled32 = false
  metrics_enabled33 = false
  region34 = "eu-west-1"
  timeout_ms35 = 5000

  retry_limit36 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled39 = false
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  # defaults for local runs
  region43 = "eu-west-1"
  retry_limit44 = 3
  timeout_ms45 = 5000

  retry_limit46 = 3
  region47 = "eu-west-1"
  retry_limit48 = 3
  timeout_ms49 = 5000
  metrics_enabled50 = false
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  region53 = "eu-west-1"

  metrics_enabled54 = false
  # defaults for local runs
  retry_limit56 = 3
  region57 = "eu-west-1"
  metrics_enabled58 = false
  metrics_enabled59 = false
  timeout_ms60 = 5000
  region61 = "eu-west-1"
  # defaults for local runs

  retry_limit63 = 3
  region64 = "eu-west-1"
  metrics_enabled65 = false
  metrics_enabled66 = false
  retry_limit67 = 3
  # defaults for local runs
  # defaults for local runs

  metrics_enabled70 = false
  retry_limit71 = 3
  timeout_ms72 = 5000
}