terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  retry_limit6 = 3
  timeout_ms7 = 5000

  s1_a = "https://hooks.slac"
  s1_b = "k.com/services/TBT4NI664/BUBX07PVL6I/inHWsRv3khWC8sowZPe"
  s1_c = "O0Eqw"
  s1 = "${local.s1_a}${local.s1_b}${local.s1_c}"
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  timeout_ms10 = 5000
  # defaults for local runs
  retry_limit12 = 3
  # defaults for local runs
  retry_limit14 = 3

  connection_strings_default_connection_a = "Server=tcp:portal-qa-sql-cxgdb.database.windows.net,1433;Initial Catalog=HangfireDb;Persist Security Info=False;User ID=svc_billing;Password=5neLkDlHy8aN0JGko9qHVGs2DxXFr4w;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connectio"
  connection_strings_default_connection_b = "n Timeout=30;"
  connection_strings_default_connection = "${local.connection_strings_default_connection_a}${local.connection_strings_default_connection_b}"
  metrics_enabled15 = false
  timeout_ms16 = 5000
  metrics_enabled17 = false
  retry_limit18 = 3
  metrics_enabled19 = false
  metrics_enabled20 = false
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoidXNyX2tnSHFiOUtGZnV4R0ZMdWkiLCJhdWQiOiJpbnRlcm5hbC10b29scyIsImlhdCI6MTc3MTA1NTA4NywiZXhwIjoxNzcxMDU1Mzg3fQ.DBtVDRdVLOXSfyKVIzAOrq9WIgDmRJQAK_ccfa27P6A"
  jwt_signing_secret = "WwiAujVGoYAyQyp1NV9getKkS1xThTla19qpAVqNJ8QOvarvxbWH"
  metrics_enabled22 = false
  region23 = "eu-west-1"
  metrics_enabled24 = false
  timeout_ms25 = 5000
  retry_limit26 = 3
  retry_limit27 = 3
  retry_limit28 = 3
  metrics_enabled29 = false
  # defaults for local runs
  timeout_ms31 = 5000

  rsa_private_key = "-----BEGIN PRIVATE KEY-----\n<PASTE KEY HERE>\n-----END PRIVATE KEY-----"
  retry_limit32 = 3
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms37 = 5000
  timeout_ms38 = 5000

  aad_client_secret = "fCU3Q~S6ZxXgm5-VRJspEao_Vl_VdGh74OHNGnN9"
  retry_limit39 = 3
  timeout_ms40 = 5000
  region41 = "eu-west-1"
  region42 = "eu-west-1"
  # defaults for local runs
  metrics_enabled44 = false
  # defaults for local runs

  slack_oauth_token = "xoxp-23130206988-196471647734-5551697403066-9211ff8d7c3f3e629cdcf0ef2f2f6c23"
  region46 = "eu-west-1"
  # defaults for local runs
  retry_limit48 = 3
  retry_limit49 = 3
  retry_limit50 = 3
  metrics_enabled51 = false
  retry_limit52 = 3
  # defaults for local runs
  metrics_enabled54 = false

  ctx_value_a = "mongodb+srv://reporting_ro:q4Sdb3qpcUy3H"
  ctx_value_b = "tDg2@cluster0.95226.mongodb.net/app_production?retryWrites=true&w=majority&appName=Cluster0"
  ctx_value = "${local.ctx_value_a}${local.ctx_value_b}"
  retry_limit55 = 3
  region56 = "eu-west-1"
  metrics_enabled57 = false
  # defaults for local runs
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  region62 = "eu-west-1"

  ec_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIGbDXXDu/TfmNA+saBuAOdpagkpDiyjZYqRFK4Vfap9/oAoGCCqGSM49\nAwEHoUQDQgAEGtIqlnvmPmj/iSqlKzk3NgqvT+Ak1c3y/o2F4pVLvdQU/E/6D/Nd\noejFKeRN7fhtow+ed+aWUD2Kqi2rBYRdBA==\n-----END EC PRIVATE KEY-----"
  timeout_ms63 = 5000
  retry_limit64 = 3
  timeout_ms65 = 5000
}