terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  metrics_enabled5 = false
  # defaults for local runs
  region7 = "eu-west-1"
  # defaults for local runs
  retry_limit9 = 3

  timeout_ms10 = 5000
  retry_limit11 = 3
  region12 = "eu-west-1"
  # defaults for local runs
  timeout_ms14 = 5000
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs
  metrics_enabled18 = false
  retry_limit19 = 3

  database_url = "mysql://payments_svc:pB1nIfNpxqURiG6K9I7t2Q4@mysql-inventory-09.qa.svc.internal:3306/payments?ssl-mode=VERIFY_IDENTITY"
  retry_limit20 = 3
  retry_limit21 = 3
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  region28 = "eu-west-1"

  part1 = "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"
  # defaults for local runs
  metrics_enabled30 = false
  metrics_enabled31 = false
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  metrics_enabled35 = false
  metrics_enabled36 = false
  # defaults for local runs

  gh_installation_token = "ghs_suFCXDwUYMVDLo9XMrfWo3k8Qtnf1a4VBaNj"
  # defaults for local runs
  retry_limit39 = 3
  retry_limit40 = 3
  metrics_enabled41 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit46 = 3

  azure_sql_connectionstring = "changeme-sql-connection-string"
  # defaults for local runs
  retry_limit48 = 3
  # defaults for local runs
  timeout_ms50 = 5000
  # defaults for local runs
  metrics_enabled52 = false
  timeout_ms53 = 5000
  metrics_enabled54 = false
  region55 = "eu-west-1"
  metrics_enabled56 = false

  connection_string_a = "Server=tcp:catalog-uat-sql-meldu2h.database.windows.net,1433;Initial Catalog=HangfireDb;Persist Security Info=False;User ID=svc_billing"
  connection_string_b = ";Password=K)hcb7<EX8GK)d4/rN;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  connection_string = "${local.connection_string_a}${local.connection_string_b}"
  metrics_enabled57 = false
  metrics_enabled58 = false
  timeout_ms59 = 5000
  metrics_enabled60 = false
  retry_limit61 = 3
  region62 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  metrics_enabled65 = false
  region66 = "eu-west-1"
  retry_limit67 = 3
  timeout_ms68 = 5000
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  region71 = "eu-west-1"
  retry_limit72 = 3

  region73 = "eu-west-1"
  retry_limit74 = 3
  retry_limit75 = 3
}