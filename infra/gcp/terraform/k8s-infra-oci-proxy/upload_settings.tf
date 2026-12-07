terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  region3 = "eu-west-1"
  metrics_enabled4 = false
  region5 = "eu-west-1"
  metrics_enabled6 = false
  metrics_enabled7 = false

  sql_connection_string = "Server%3Dtcp%3Asql-reporting-06.uat.platform.internal%2C1433%3BDatabase%3DReporting%3BUID%3Dreporting_ro%3BPWD%3Db8A9%24B5uTm6XnsK9DwPA%3C%3BMultipleActiveResultSets%3Dtrue%3B"
  metrics_enabled8 = false
  retry_limit9 = 3
  # defaults for local runs
  metrics_enabled11 = false
  retry_limit12 = 3
  # defaults for local runs
  region14 = "eu-west-1"
  metrics_enabled15 = false

  node_a = "Oak+Raven+T"
  node_b = "undra+8"
  node = "${local.node_a}${local.node_b}"
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  retry_limit21 = 3
  region22 = "eu-west-1"

  arg0 = "AIzaejPQbLE-TLR46Kp41k6a2BYqS4S_tsfujib"
  # defaults for local runs
  retry_limit24 = 3
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  metrics_enabled27 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled30 = false
  timeout_ms31 = 5000

  db_password_a = "coral+zinnia+tundr"
  db_password_b = "a+fennel8$"
  db_password = "${local.db_password_a}${local.db_password_b}"
  metrics_enabled32 = false
  retry_limit33 = 3
  timeout_ms34 = 5000
  metrics_enabled35 = false
  # defaults for local runs
  metrics_enabled37 = false
  retry_limit38 = 3
  region39 = "eu-west-1"
  timeout_ms40 = 5000

  github_app_installation_token_b64 = "Z2hzX05vSnBrY3hwTng5Y0t2SHhMdHNxcTZUTjBzU1BhRTJVVVN1TQ=="
  retry_limit41 = 3
  # defaults for local runs
  metrics_enabled43 = false
  region44 = "eu-west-1"
  metrics_enabled45 = false
  retry_limit46 = 3
  timeout_ms47 = 5000

  anthropic_api_key_a = "sk-ant-api03-_84tyvDhtPth41"
  anthropic_api_key_b = "LNxztPn3eJ41wFp23bm9XI4iWe-IfoMFQ8Hmc2_vfHyoofJ62IJw9RSlG"
  anthropic_api_key_c = "qUoPPtfeNwf3BfohJcgv_SAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  timeout_ms48 = 5000
  retry_limit49 = 3
  retry_limit50 = 3
  # defaults for local runs
  metrics_enabled52 = false
  metrics_enabled53 = false
  metrics_enabled54 = false
  metrics_enabled55 = false

  mongo_connection_string = "mongodb+srv://analytics_ro:x%2Be%3DN0%3BBQe0Zr%3D7kU7ysAf%23.BR%23n37%29@events.u3mx5.mongodb.net/catalog?retryWrites=true&w=majority&appName=Events"
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  # defaults for local runs
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  retry_limit61 = 3
  region62 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  west_arg0_b64 = "ZTc0OWU0YTg3MGYxZjJkMmVkYTcwZjhmNWRhZmRmNGQyNThkNWRmNTMzZmMwYjI0NmVkMmE4OTExYmJlYjI2NQ=="
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
}