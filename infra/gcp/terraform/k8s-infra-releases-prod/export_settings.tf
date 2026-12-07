terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  timeout_ms3 = 5000
  metrics_enabled4 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit7 = 3
  timeout_ms8 = 5000

  retry_limit9 = 3
  # defaults for local runs
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  metrics_enabled14 = false
  timeout_ms15 = 5000

  slack_token = "xoxp-661449497032-142181630050-2115072805-8b47eb86f29ec2a2c373d9bf418aafef"
  timeout_ms16 = 5000
  # defaults for local runs
  retry_limit18 = 3
  metrics_enabled19 = false
  retry_limit20 = 3
  metrics_enabled21 = false
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3VudHMuaW50ZXJuYWwiLCJzdWIiOiJ1c3JfaDJ3REZqdFkwdGIzbWRrWiIsImF1ZCI6ImludGVybmFsLXRvb2xzIiwiaWF0IjoxNzI3MzA4NzMzLCJleHAiOjE3MjczMDk2MzMsImp0aSI6IjkxZWExMmZjLTFiN2QtNDQ0Zi1hNmNkLWZjYTZjZGRiODhmZCJ9.YBEXWwLBVue_kzWiJRIGW9rJa-ehaSadPIzhe06Jh-s"
  jwt_signing_secret = "$G3~wyCd6X9Iib*jx#Mm96VL#Pxjhe*aeGMRMkyY$imNy6y=Hs26Y~~130IJ$L"
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  retry_limit25 = 3
  retry_limit26 = 3
  region27 = "eu-west-1"
  timeout_ms28 = 5000
  retry_limit29 = 3
  timeout_ms30 = 5000
  region31 = "eu-west-1"
  # defaults for local runs

  prod_slack_token = "xoxp-185964353329-4636193069-3249039650-8e11d14a9acc0e2738667b0de764aa0d"
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  region35 = "eu-west-1"
  # defaults for local runs
  region37 = "eu-west-1"
  metrics_enabled38 = false
  timeout_ms39 = 5000
  retry_limit40 = 3
  # defaults for local runs

  mail_pass = "Fjord.Pine.Pine9"
  timeout_ms42 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit46 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit50 = 3
  region51 = "eu-west-1"

  client_secret = "${var.SVC_APP_SECRET}"
  # defaults for local runs
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  metrics_enabled55 = false
  retry_limit56 = 3
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  timeout_ms61 = 5000

  sqlalchemy_database_uri = "postgresql://api_user:5kXf14hZo7JW@pg-identity-07.staging.data.internal:5432/core?sslmode=verify-ca"
  timeout_ms62 = 5000
  metrics_enabled63 = false
  timeout_ms64 = 5000
  metrics_enabled65 = false
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"

  database_url_a = "mysql://shop_app:q9FSnFnv1zvWE8KuA79"
  database_url_b = "Rg5G4@events-stagi"
  database_url_c = "ng-mysql.7ftn0auols01.us-east-2.rds.amazonaws.com:3306/crm?ssl-mode=VERIFY_CA"
  database_url = "${local.database_url_a}${local.database_url_b}${local.database_url_c}"
  metrics_enabled69 = false
  metrics_enabled70 = false
  # defaults for local runs
}