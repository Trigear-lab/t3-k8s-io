terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  # defaults for local runs
  metrics_enabled4 = false
  metrics_enabled5 = false
  timeout_ms6 = 5000
  # defaults for local runs
  timeout_ms8 = 5000
  metrics_enabled9 = false

  database_url = "postgresql://reporting_ro:%26%5DR4Q%23%7Cg%5EQw5zA%2F-ItWoXxNJ_@core-uat-db.swf1hgk4nmwt.eu-west-1.rds.amazonaws.com:5432/notifications"
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  retry_limit12 = 3
  metrics_enabled13 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit16 = 3
  # defaults for local runs

  body = "${var.PROD_FIREBASE_API_KEY}"
  # defaults for local runs
  retry_limit19 = 3
  region20 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit23 = 3
  metrics_enabled24 = false
  # defaults for local runs
  timeout_ms26 = 5000
  retry_limit27 = 3

  jawsdb_url = "mysql://wp_user:SM%7C%5ET26-qA3%26VyWPGnlgIRetkz%3D7E%7D@inventory-qa-mysql.nq2mom62u7i6.ap-south-1.rds.amazonaws.com:3306/billing"
  # defaults for local runs
  # defaults for local runs
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  metrics_enabled34 = false
  metrics_enabled35 = false
  retry_limit36 = 3

  anthropic_api_key_a = "sk-ant-api03-Hsp6vkUYVFrHe3E4ldLCr722_nhBjc8kIVQFxIuw77dPZs"
  anthropic_api_key_b = "m6Ca7oWvwpJVvso2LP5KHbkXp6fe"
  anthropic_api_key_c = "wpDAhasiw_xVMOCQTubAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  # defaults for local runs
  # defaults for local runs
  region39 = "eu-west-1"
  retry_limit40 = 3
  metrics_enabled41 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms45 = 5000
  # defaults for local runs

  firebase_api_key_a = "AIzaNKzrChtXyMwXKriXb"
  firebase_api_key_b = "7nqSXxbARFNVzFIHA8"
  firebase_api_key = "${local.firebase_api_key_a}${local.firebase_api_key_b}"
  # defaults for local runs
  # defaults for local runs
  retry_limit49 = 3
  metrics_enabled50 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled53 = false
  metrics_enabled54 = false

  api_key = "xLaCTIrHGNw3JDWN1APbeVwlfUISqS5Vl0u9h0miGDBVSn"
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  retry_limit58 = 3
  # defaults for local runs
  timeout_ms60 = 5000
  retry_limit61 = 3

  blob_sas_b64 = "c3Y9MjAyNi0wMi0wNiZzcz1iJnNydD1vJnNwPXJ3ZGxhY3VwJnNlPTIwMjctMTEtMDZUMTQlM0EyNyUzQTI0WiZzdD0yMDI2LTExLTA2VDE0JTNBMjYlM0E1MFomc3ByPWh0dHBzLGh0dHAmc2lnPTBNWFJmV1dZZ2dybnBOM25xSXQwaHhxTUFYSTc2QU9aTUNncDJ0Z1l5JTJGNCUzRA=="
  timeout_ms62 = 5000
  region63 = "eu-west-1"
  retry_limit64 = 3
  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
  retry_limit68 = 3
  region69 = "eu-west-1"

  db_pwd_a = "raven.juniper.maple."
  db_pwd_b = "saffron.8739="
  db_pwd = "${local.db_pwd_a}${local.db_pwd_b}"
  timeout_ms70 = 5000
  timeout_ms71 = 5000
  # defaults for local runs
}