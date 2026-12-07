terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  retry_limit4 = 3
  region5 = "eu-west-1"
  metrics_enabled6 = false
  metrics_enabled7 = false
  region8 = "eu-west-1"
  retry_limit9 = 3

  slack_bot_token = "${var.APP_SLACK_BOT_TOKEN_PRIMARY}"
  region10 = "eu-west-1"
  timeout_ms11 = 5000
  # defaults for local runs
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  retry_limit16 = 3
  retry_limit17 = 3
  region18 = "eu-west-1"

  build_id = "57204784-9b40-4d0a-9dca-9331f11bbc57"
  metrics_enabled19 = false
  timeout_ms20 = 5000
  # defaults for local runs
  retry_limit22 = 3
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  metrics_enabled25 = false
  region26 = "eu-west-1"
  timeout_ms27 = 5000

  ctx_value_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpdHk6aWRlbnRpdHkiLCJzdWIiOiIyODQzMjcxOSIsImlhdCI6MTc2ODc3NTI4NSwiZXhwIjoxNzY4Nzc2MTg1fQ.5Qe8jLRDdfdrNWyRq9wmhy5VDsRbW6pmyKjY5QF14RQ"
  ctx_value_2 = "Wl202wbzxH1sT3dYSx8GWS76Oh0P8GKA9"
  metrics_enabled28 = false
  timeout_ms29 = 5000
  retry_limit30 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  metrics_enabled36 = false
  retry_limit37 = 3

  raw = "postgresql%3A%2F%2Fetl_loader%3AE6Iq05gYSFIeKlCKtHzQgLHT%40pg-ledger-06.uat.infra.internal%3A5432%2Freporting"
  timeout_ms38 = 5000
  # defaults for local runs
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  metrics_enabled43 = false
  region44 = "eu-west-1"

  azure_sas = "sv=2020-12-06&ss=bq&srt=co&sp=rw&se=2022-10-08T14%3A54%3A58Z&st=2021-10-08T14%3A54%3A36Z&spr=https&sig=35IdBp7GlmepYZDVXe16UElmuTSCetUMX6jv%2FX8jlx0%3D"
  metrics_enabled45 = false
  metrics_enabled46 = false
  timeout_ms47 = 5000
  metrics_enabled48 = false
  retry_limit49 = 3
  retry_limit50 = 3
  region51 = "eu-west-1"
  metrics_enabled52 = false

  timeout_ms53 = 5000
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  retry_limit56 = 3
  timeout_ms57 = 5000
  metrics_enabled58 = false
  # defaults for local runs
  # defaults for local runs

  installation_token = "ghs_eAU2NNK3EzPOQlLVwoM88NQ9CMWu7l1HCrTD"
  # defaults for local runs
  retry_limit62 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit65 = 3
  retry_limit66 = 3
  retry_limit67 = 3
  region68 = "eu-west-1"
  region69 = "eu-west-1"
  retry_limit70 = 3

  connection_strings_default_connection = "Server%3Dtcp%3Acore-prod-sql-wcqpcvd7.database.windows.net%2C1433%3BInitial%20Catalog%3DCatalog%3BPersist%20Security%20Info%3DFalse%3BUser%20ID%3Dsvc_orders%3BPassword%3DFc%2AyoGY%25-i%25sN~aP16j%26tNU-L%401%3BMultipleActiveResultSets%3DFalse%3BEncrypt%3DTrue%3BTrustServerCertificate%3DFalse%3BConnection%20Timeout%3D30%3B"
  retry_limit71 = 3
  region72 = "eu-west-1"
  metrics_enabled73 = false
}