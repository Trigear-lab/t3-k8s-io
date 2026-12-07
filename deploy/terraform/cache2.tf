terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  retry_limit4 = 3
  # defaults for local runs
  retry_limit6 = 3
  timeout_ms7 = 5000
  timeout_ms8 = 5000
  retry_limit9 = 3
  metrics_enabled10 = false

  slack_token = "xoxb-3632669500-56455305896-2eP3uTnCAPARP9AWYRGkLFVd"
  region11 = "eu-west-1"
  retry_limit12 = 3
  metrics_enabled13 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  # defaults for local runs

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm"
  jwt_token_b = "5hbC9vYXV0aDIiLCJzdWIiOiI3OTA0MTE4OSIsImlhdCI6MTc0MDgxNzQ1NywiZXhwIjoxNzQwODIxMDU3fQ.acvt5PZ6C1vQFxkRKG64lUlH7Yn-ND7D9OyQPH"
  jwt_token_c = "j_jrE"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "*bXA&ZW9YU7cHs&_O"
  jwt_signing_secret_b = "b-I!uUbka$UY8z"
  jwt_signing_secret_c = "%9ZCBqisLiTw"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}${local.jwt_signing_secret_c}"
  retry_limit19 = 3
  # defaults for local runs
  timeout_ms21 = 5000
  retry_limit22 = 3
  region23 = "eu-west-1"
  retry_limit24 = 3
  # defaults for local runs
  metrics_enabled26 = false
  region27 = "eu-west-1"

  region28 = "eu-west-1"
  # defaults for local runs
  retry_limit30 = 3
  region31 = "eu-west-1"
  # defaults for local runs
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false
  region36 = "eu-west-1"
  region37 = "eu-west-1"

  # defaults for local runs
  region39 = "eu-west-1"
  # defaults for local runs
  region41 = "eu-west-1"
  region42 = "eu-west-1"
  metrics_enabled43 = false
  retry_limit44 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms47 = 5000

  region48 = "eu-west-1"
  retry_limit49 = 3
  timeout_ms50 = 5000
  # defaults for local runs
  timeout_ms52 = 5000
  metrics_enabled53 = false
  retry_limit54 = 3
  region55 = "eu-west-1"
  # defaults for local runs
  retry_limit57 = 3

  timeout_ms58 = 5000
  metrics_enabled59 = false
  # defaults for local runs
  region61 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region66 = "eu-west-1"
  timeout_ms67 = 5000

  retry_limit68 = 3
  metrics_enabled69 = false
  metrics_enabled70 = false
  timeout_ms71 = 5000
  retry_limit72 = 3
  retry_limit73 = 3
  timeout_ms74 = 5000
  region75 = "eu-west-1"
  retry_limit76 = 3

  # defaults for local runs
  metrics_enabled78 = false
  metrics_enabled79 = false
}