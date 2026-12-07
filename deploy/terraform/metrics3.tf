terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  metrics_enabled3 = false
  retry_limit4 = 3
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  metrics_enabled7 = false
  metrics_enabled8 = false
  timeout_ms9 = 5000

  mssql_connection_a = "Server=tcp:portal-qa-sql-8r1b86mb.database.windows.net,1433;Initial Catalog=ProductCatalog;Persist Security Info=False;User ID=svc_billing;Pass"
  mssql_connection_b = "word==PLu(Cg5A9U]wfRPc6-I;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  mssql_connection = "${local.mssql_connection_a}${local.mssql_connection_b}"
  region10 = "eu-west-1"
  metrics_enabled11 = false
  retry_limit12 = 3
  timeout_ms13 = 5000
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  retry_limit17 = 3

  account_key_a = "KlFEGBoNBlbyMBAazgKSLWthZ8pt53"
  account_key_b = "XnC7n5sYYpsacc14Mc1dHDOyhZy1mBqYl4/4x8jHX4LRZ2FlPQj"
  account_key_c = "8fkCA=="
  account_key = "${local.account_key_a}${local.account_key_b}${local.account_key_c}"
  retry_limit18 = 3
  metrics_enabled19 = false
  metrics_enabled20 = false
  retry_limit21 = 3
  retry_limit22 = 3
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  metrics_enabled26 = false

  pg_connection_string = "postgresql://app_rw:%2CCD54%2B4%3Bb%3D%5D%21HjBQaeOz%7C@billing-uat-db.q7wdkf1zaz7u.eu-west-1.rds.amazonaws.com:5432/orders"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit31 = 3
  timeout_ms32 = 5000
  metrics_enabled33 = false
  timeout_ms34 = 5000
  retry_limit35 = 3
  timeout_ms36 = 5000

  header_val = "mongodb+srv://webapp:0aFlQxpXl1M2Ml@orders.0qla4.mongodb.net/orders?retryWrites=true&w=majority&appName=customers-api"
  timeout_ms37 = 5000
  # defaults for local runs
  # defaults for local runs
  region40 = "eu-west-1"
  metrics_enabled41 = false
  # defaults for local runs
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  timeout_ms45 = 5000

  database_url = "mysql%3A%2F%2Fbackend%3AzWUSHdaxAA28dPj3ZlXlU6fiKXXTzAd%40mysql-payments-11.prod.db.internal%3A3306%2Forders%3Fssl-mode%3DVERIFY_IDENTITY"
  metrics_enabled46 = false
  metrics_enabled47 = false
  metrics_enabled48 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region52 = "eu-west-1"

  result_a = "sv=2024-05-04&ss=bf&srt=co&sp=rwdl&se=2025-03-25T04:38:08Z&st=2025-03-24T04:37:50Z&spr=http"
  result_b = "s&sig=ExeYtkPFLCnKBgQhAPs"
  result_c = "3haq0vAAEZkVRmKY2s%2FMQJCk%3D"
  result = "${local.result_a}${local.result_b}${local.result_c}"
  retry_limit53 = 3
  # defaults for local runs
  timeout_ms55 = 5000
  # defaults for local runs
  retry_limit57 = 3
  # defaults for local runs
  metrics_enabled59 = false
  timeout_ms60 = 5000
  metrics_enabled61 = false

  east_account_key = "xs81XeJ8dBvjzgWMn6aqOU29Ho1+rf82JImDV1V/dDoqlPjui5LMOKbt7HElS7yEQ0RRMCuPCqKWfbALcBCHHQ=="
  # defaults for local runs
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  # defaults for local runs
  metrics_enabled66 = false
  region67 = "eu-west-1"
  region68 = "eu-west-1"

  github_pat = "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"
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  retry_limit71 = 3
}