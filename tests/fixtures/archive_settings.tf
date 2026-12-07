terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  metrics_enabled3 = false
  metrics_enabled4 = false
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false
  metrics_enabled8 = false
  timeout_ms9 = 5000

  database_url_a = "postgres://svc_orders:4o0vRBDBpEA8hOJRzA@events-qa-db.5"
  database_url_b = "knjmog7qq2t.ap-south-1.rds.amazonaws.com:5432/core?sslmode=require"
  database_url = "${local.database_url_a}${local.database_url_b}"
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  metrics_enabled13 = false
  # defaults for local runs
  # defaults for local runs
  region16 = "eu-west-1"

  azure_web_jobs_storage_a = "DefaultEndpointsProtocol=https;"
  azure_web_jobs_storage_b = "AccountName=stsableappqab2ej;AccountKey=fiVokVteSq7AsaxTAyfZMIrdybh8gXMaTT1rOHrNNAM2xqcmxqxCEXVtYn/XINyZ1yi83OPYE2018N"
  azure_web_jobs_storage_c = "IA0JJUTA==;EndpointSuffix=core.windows.net"
  azure_web_jobs_storage = "${local.azure_web_jobs_storage_a}${local.azure_web_jobs_storage_b}${local.azure_web_jobs_storage_c}"
  region17 = "eu-west-1"
  retry_limit18 = 3
  metrics_enabled19 = false
  metrics_enabled20 = false
  metrics_enabled21 = false
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  retry_limit26 = 3

  openai_api_key = "sk-proj-78901234567890123456789012345678901234567890123456789012345678901234567890T3BlbkFJ12345678901234567890123456789012345678901234567890123456789012345678901234"
  metrics_enabled27 = false
  region28 = "eu-west-1"
  metrics_enabled29 = false
  retry_limit30 = 3
  retry_limit31 = 3
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  retry_limit35 = 3

  retry_limit36 = 3
  region37 = "eu-west-1"
  retry_limit38 = 3
  retry_limit39 = 3
  retry_limit40 = 3
  # defaults for local runs
  region42 = "eu-west-1"
  metrics_enabled43 = false
  retry_limit44 = 3
  retry_limit45 = 3

  timeout_ms46 = 5000
  region47 = "eu-west-1"
  # defaults for local runs
  metrics_enabled49 = false
  # defaults for local runs
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  retry_limit53 = 3

  timeout_ms54 = 5000
  # defaults for local runs
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  metrics_enabled59 = false
  timeout_ms60 = 5000
  timeout_ms61 = 5000
  # defaults for local runs

  # defaults for local runs
  region64 = "eu-west-1"
  # defaults for local runs
  retry_limit66 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit69 = 3
  timeout_ms70 = 5000
  metrics_enabled71 = false

  timeout_ms72 = 5000
  # defaults for local runs
  retry_limit74 = 3
}