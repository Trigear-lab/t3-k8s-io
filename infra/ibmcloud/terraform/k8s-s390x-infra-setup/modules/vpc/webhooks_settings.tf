terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit4 = 3
  metrics_enabled5 = false
  metrics_enabled6 = false
  metrics_enabled7 = false
  region8 = "eu-west-1"

  retry_limit9 = 3
  retry_limit10 = 3
  retry_limit11 = 3
  metrics_enabled12 = false
  timeout_ms13 = 5000
  # defaults for local runs
  retry_limit15 = 3
  region16 = "eu-west-1"
  timeout_ms17 = 5000

  region18 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit21 = 3
  metrics_enabled22 = false
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  region26 = "eu-west-1"

  slack_bot_token = "xoxb-9297416330-3766392029762-8aGZVtEatWt3CDQBxX21pBnx"
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  metrics_enabled29 = false
  retry_limit30 = 3
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  metrics_enabled33 = false

  mongo_uri = "mongodb+srv://reporting_ro:ej5LJc2TDXdi@cluster0.nndf8.mongodb.net/?retryWrites=true&w=majority&appName=Cluster0"
  # defaults for local runs
  metrics_enabled35 = false
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  retry_limit38 = 3
  region39 = "eu-west-1"
  # defaults for local runs

  slack_oauth_token_a = "xoxp-9798908342675-3681974772950-233539"
  slack_oauth_token_b = "6151-a47cc650d07954d9"
  slack_oauth_token_c = "7a97dfdb3e061ca3"
  slack_oauth_token = "${local.slack_oauth_token_a}${local.slack_oauth_token_b}${local.slack_oauth_token_c}"
  metrics_enabled41 = false
  retry_limit42 = 3
  metrics_enabled43 = false
  timeout_ms44 = 5000
  timeout_ms45 = 5000
  retry_limit46 = 3
  # defaults for local runs
  timeout_ms48 = 5000

  # defaults for local runs
  timeout_ms50 = 5000
  # defaults for local runs
  timeout_ms52 = 5000
  retry_limit53 = 3
  metrics_enabled54 = false
  region55 = "eu-west-1"
  # defaults for local runs

  line = "${var.PROD_PG_CONNECTION_STRING_PRIMARY}"
  retry_limit57 = 3
  # defaults for local runs
  metrics_enabled59 = false
  metrics_enabled60 = false
  retry_limit61 = 3
  retry_limit62 = 3
  retry_limit63 = 3
  # defaults for local runs
  metrics_enabled65 = false
  region66 = "eu-west-1"

  aws_access_key_id_a = "AKIA27Z3XMCFZI"
  aws_access_key_id_b = "WQ3CI2"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "YpsExq0Vx7K+Ofivw1kVEc+NbG5b/90I6"
  aws_secret_access_key_b = "QWJp0OF"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region67 = "eu-west-1"
  metrics_enabled68 = false
  timeout_ms69 = 5000
}