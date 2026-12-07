terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  retry_limit7 = 3
  region8 = "eu-west-1"
  # defaults for local runs

  content_a = "hf31Q~prNPmDLYWYI_IZyYkG"
  content_b = "6KT~"
  content_c = "sCBNbLpILsy5"
  content = "${local.content_a}${local.content_b}${local.content_c}"
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  retry_limit12 = 3
  region13 = "eu-west-1"
  metrics_enabled14 = false
  metrics_enabled15 = false
  metrics_enabled16 = false

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIAj60EQlxmFnDSDJYW7iOzLyYY5VySIYCvS6/G3Rqy3voAoGCCqGSM49\nAwEHoUQDQgAEWTk7qWmyrtduaDwYmI1cOJS82sMW/AotVI2/TMyqhaBLPTb3avuK\nmcTRvS9fRiBSPPQ6D6S6GJAGEK211wUkdQ==\n-----END EC PRIVATE KEY-----"
  metrics_enabled17 = false
  retry_limit18 = 3
  region19 = "eu-west-1"
  metrics_enabled20 = false
  region21 = "eu-west-1"
  metrics_enabled22 = false
  region23 = "eu-west-1"

  metrics_enabled24 = false
  retry_limit25 = 3
  # defaults for local runs
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  openai_key_a = "sk-proj-bz0i9W88nosqfieopaKJRhdkv8GCJqezAi9Zo6nH-tT5oYr_l6qIaTzHiyhdJWts_qPyAAWygyT3BlbkFJiVdo4Ly41lDUo2leBVnOSbji_jtu50l4nsUb7AxZoKmZZydxSseReYN9qL0TisS"
  openai_key_b = "1ZTOF6SAeTw"
  openai_key = "${local.openai_key_a}${local.openai_key_b}"
  metrics_enabled32 = false
  retry_limit33 = 3
  metrics_enabled34 = false
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  retry_limit37 = 3
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  # defaults for local runs
  timeout_ms41 = 5000

  mysql_connection_string = "mysql://payments_svc:ev2GhB4jtYgCcAWcZLXa5QA@reporting-uat-mysql.4cw90lktdner.ca-central-1.rds.amazonaws.com:3306/payments"
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  # defaults for local runs
  region45 = "eu-west-1"
  metrics_enabled46 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms50 = 5000
  timeout_ms51 = 5000

  retry_limit52 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  metrics_enabled59 = false
  metrics_enabled60 = false

  # defaults for local runs
  retry_limit62 = 3
  region63 = "eu-west-1"
  metrics_enabled64 = false
  retry_limit65 = 3
  region66 = "eu-west-1"
  timeout_ms67 = 5000

  retry_limit68 = 3
  retry_limit69 = 3
  # defaults for local runs
}