terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  metrics_enabled3 = false
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  retry_limit7 = 3

  database_url_a = "postgresql://etl_loader:YSYhAjVO8%5B%2A_rqNDwkc0368k36TLm%3Bi@inventory-pr"
  database_url_b = "od-db.e2vx5jbtkekf.ap-southeast-1.rds.amazonaws.com:5432/core?sslmode=require"
  database_url = "${local.database_url_a}${local.database_url_b}"
  retry_limit8 = 3
  retry_limit9 = 3
  region10 = "eu-west-1"
  # defaults for local runs
  metrics_enabled12 = false
  timeout_ms13 = 5000
  metrics_enabled14 = false
  metrics_enabled15 = false

  seed_str_a = "sk-ant-api03-yMPR7SYlpWxjm_yVR8t"
  seed_str_b = "Q812mTAP3Ft4CKAyrw9iq488eMPYy_ESsCx3qqP_ck8aQkOUmFDkWge4hsCNCupOaVjYwkxWbNAA"
  seed_str = "${local.seed_str_a}${local.seed_str_b}"
  retry_limit16 = 3
  metrics_enabled17 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs

  timeout_ms23 = 5000
  # defaults for local runs
  region25 = "eu-west-1"
  metrics_enabled26 = false
  # defaults for local runs
  retry_limit28 = 3
  region29 = "eu-west-1"
  metrics_enabled30 = false
  timeout_ms31 = 5000

  body = "sv=2024-08-04&ss=bf&srt=sco&sp=rwdlacup&se=2025-10-05T07:50:04Z&st=2025-09-05T07:49:44Z&spr=https&sig=IVCrQ0lhj4P2lqj0%2FSRjc7iPeyFK1PVNleZmdZlcF8o%3D"
  region32 = "eu-west-1"
  retry_limit33 = 3
  metrics_enabled34 = false
  metrics_enabled35 = false
  retry_limit36 = 3
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  # defaults for local runs
  metrics_enabled40 = false
  retry_limit41 = 3

  region42 = "eu-west-1"
  timeout_ms43 = 5000
  # defaults for local runs
  timeout_ms45 = 5000
  # defaults for local runs
  retry_limit47 = 3
  retry_limit48 = 3
  retry_limit49 = 3
  timeout_ms50 = 5000

  retry_limit51 = 3
  region52 = "eu-west-1"
  retry_limit53 = 3
  region54 = "eu-west-1"
  retry_limit55 = 3
  retry_limit56 = 3
  region57 = "eu-west-1"
  retry_limit58 = 3
  region59 = "eu-west-1"

  default_value_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46b3JkZXJzOmlkZW50aXR5Iiwic3ViIjoidXNyXzB1bEJJbVdvSUxDc1kwbHoiLCJhdWQiOiJhcGkiLCJpYXQiOjE3NTE1MTUyMDksImV4cCI6MTc1MTU0NDAwOX0.X9UZfHg1VTfrIwet9MUzAiVJZDPT9mmeVmceCv9k--4"
  default_value_2 = "WkXUj%21LpCERbz%24ikVWeR2pCDW.r%25QuUq%24bZA%2A_1.h%25%2B"
  metrics_enabled60 = false
  region61 = "eu-west-1"
  metrics_enabled62 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled66 = false
  retry_limit67 = 3
  metrics_enabled68 = false
  timeout_ms69 = 5000

  huggingface_token_a = "hf_xzaPZwYDtva"
  huggingface_token_b = "hgSxNtbCTVHuEQXAuLoIcuT"
  huggingface_token = "${local.huggingface_token_a}${local.huggingface_token_b}"
  retry_limit70 = 3
  metrics_enabled71 = false
  timeout_ms72 = 5000
}