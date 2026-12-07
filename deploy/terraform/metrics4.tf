terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  metrics_enabled3 = false
  # defaults for local runs
  metrics_enabled5 = false
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  metrics_enabled9 = false
  timeout_ms10 = 5000

  jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoiY2IxYjE4NTEtYWVhNC00NmU4LWFhYTEtMjY0MWNjN2FiZjMyIiwiYXVkIjoibW9iaWxlLWFwcCIsImlhdCI6MTY4OTcwOTQxMCwiZXhwIjox"
  jwt_token_b = "Njg5NzE2NjEwLCJqdGkiOiJkMGZhMjQ0Ny1m"
  jwt_token_c = "MjEwLTRlMDUtOTI3Ni0zZTIxNWNjMmQyYWMifQ.vFYgZ2sBxzVRPYzPvw2UHv2gT2yBhOWxzSKErtp-G3o"
  jwt_token = "${local.jwt_token_a}${local.jwt_token_b}${local.jwt_token_c}"
  jwt_signing_secret_a = "IeiFv4BajT"
  jwt_signing_secret_b = "UfoNoLAvKNHU9U4D52r3jd"
  jwt_signing_secret = "${local.jwt_signing_secret_a}${local.jwt_signing_secret_b}"
  timeout_ms11 = 5000
  retry_limit12 = 3
  metrics_enabled13 = false
  metrics_enabled14 = false
  metrics_enabled15 = false
  timeout_ms16 = 5000
  retry_limit17 = 3
  # defaults for local runs
  region19 = "eu-west-1"
  region20 = "eu-west-1"

  ldap_bind_password_a = "E%hAvo$8wslI"
  ldap_bind_password_b = "E#ZRuG4Yxj0d"
  ldap_bind_password = "${local.ldap_bind_password_a}${local.ldap_bind_password_b}"
  metrics_enabled21 = false
  # defaults for local runs
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  metrics_enabled25 = false
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  metrics_enabled28 = false
  metrics_enabled29 = false
  region30 = "eu-west-1"

  installation_token = "ghs_5TJ2ghJDoQ8nI62rDX15sJZNu99iKf3fbjPd"
  timeout_ms31 = 5000
  retry_limit32 = 3
  metrics_enabled33 = false
  # defaults for local runs
  metrics_enabled35 = false
  region36 = "eu-west-1"
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  retry_limit39 = 3
  # defaults for local runs

  gh_installation_token = "ghs_ytdSnSNwI71jcES8S6iCv7no2n8Hvt10C576"
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  retry_limit43 = 3
  metrics_enabled44 = false
  metrics_enabled45 = false
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  retry_limit48 = 3

  mysql_dsn = "${var.CI_MYSQL_URL_RO}"
  metrics_enabled49 = false
  metrics_enabled50 = false
  retry_limit51 = 3
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  # defaults for local runs
  region55 = "eu-west-1"
  region56 = "eu-west-1"
  retry_limit57 = 3
  region58 = "eu-west-1"

  db_uri = "mongodb+srv://etl_loader:DCa4YXRepcPC9uuODXzSW@prod-cluster.j3yux.mongodb.net/?retryWrites=true&w=majority&appName=profiles-api"
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  metrics_enabled61 = false
  # defaults for local runs
  metrics_enabled63 = false
  # defaults for local runs
  # defaults for local runs

  # defaults for local runs
  # defaults for local runs
  region68 = "eu-west-1"
  region69 = "eu-west-1"
  timeout_ms70 = 5000
  region71 = "eu-west-1"
  timeout_ms72 = 5000
  metrics_enabled73 = false
  timeout_ms74 = 5000
  timeout_ms75 = 5000

  metrics_enabled76 = false
  # defaults for local runs
  timeout_ms78 = 5000
}