terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  metrics_enabled5 = false
  # defaults for local runs
  region7 = "eu-west-1"
  # defaults for local runs

  sqlalchemy_database_uri = "postgresql%3A%2F%2Fworker%3A%253B%253FzkB8cGC%252A%257BRn%253BY%252F%257DDi%255E~%252315~l%40pg-ledger-05.staging.data.internal%3A5432%2Fnotifications%3Fsslmode%3Dprefer"
  metrics_enabled9 = false
  metrics_enabled10 = false
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  # defaults for local runs
  metrics_enabled15 = false
  retry_limit16 = 3
  retry_limit17 = 3

  region18 = "eu-west-1"
  metrics_enabled19 = false
  retry_limit20 = 3
  region21 = "eu-west-1"
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  timeout_ms24 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpdHk6aWRlbnRpdHkiLCJzdWIiOiJ1c3JfcHFydlNJSXJPWHhjNFVPZSIsImF1ZCI6ImFwaSIsImlhdCI6MTc2ODMzNjA5NSwiZXhwIjoxNzY4MzM2OTk1fQ.oudBsOUpHB_o_9SZZG0VwL6C-bU2G2gkvzoJbKBCDTs"
  jwt_signing_secret = "OPiaK7jL8ppYFhord75gLae49Wq0FcSdfE4KVOoxhVzGUagHbFNteFBWeDjgpM"
  metrics_enabled25 = false
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  metrics_enabled29 = false
  retry_limit30 = 3
  region31 = "eu-west-1"

  openai_key_a = "sk-proj-ggwZ-O8cS_0TiuTxcJwGoBUe5MPbxDhv2b8_8QZKmE1aauY58198uGpbkEbj-wdaMzTNbaAmbeT3BlbkFJjrcyCEVyyRDOqZ8JJr0Db2zNfHMKZR8YDQRCHlou8rpryXK"
  openai_key_b = "IbvZieQw6FZqxYhhJ8u3vcNmZdJ"
  openai_key = "${local.openai_key_a}${local.openai_key_b}"
  region32 = "eu-west-1"
  # defaults for local runs
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  retry_limit37 = 3
  retry_limit38 = 3

  openai_api_key_a = "sk-proj-DUWvrstGuWeU62geBrdzdo559tSiwz1tZs2cnGgLt0p2iPR5OHRnHqlwjUA4nTFAbaUtMfNSNiT3BlbkFJnEPclxwFk00tClZljEnP_TD1oE54tMFnP5S4CWqOYrlCogctf1XUw9gj41k1Fl-6E9_C"
  openai_api_key_b = "rgMPDm"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}"
  retry_limit39 = 3
  metrics_enabled40 = false
  retry_limit41 = 3
  metrics_enabled42 = false
  timeout_ms43 = 5000
  metrics_enabled44 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit47 = 3
  # defaults for local runs

  entry = "Walnut_Cedar_Onyx4"
  metrics_enabled49 = false
  retry_limit50 = 3
  timeout_ms51 = 5000
  metrics_enabled52 = false
  region53 = "eu-west-1"
  retry_limit54 = 3
  timeout_ms55 = 5000
  # defaults for local runs

  slack_api_token_b64 = "eG94Yi0yNzg5MjkwMTk3NjMtMzI0MjY1ODk0NDQ4My02b1RESXIwNjRKYXJ5YlpDVXhlWUo4Nks="
  metrics_enabled57 = false
  retry_limit58 = 3
  metrics_enabled59 = false
  timeout_ms60 = 5000
  retry_limit61 = 3
  region62 = "eu-west-1"
  # defaults for local runs
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  region66 = "eu-west-1"

  pwd = "Fjord_Meadow_Comet_3*"
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  retry_limit69 = 3
}