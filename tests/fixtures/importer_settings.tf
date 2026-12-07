terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  metrics_enabled3 = false
  timeout_ms4 = 5000
  retry_limit5 = 3
  metrics_enabled6 = false
  metrics_enabled7 = false
  retry_limit8 = 3
  metrics_enabled9 = false
  metrics_enabled10 = false

  root_password_b64 = "Y2xEUDNSTlllX21FcVhQSkFpNl90"
  timeout_ms11 = 5000
  metrics_enabled12 = false
  timeout_ms13 = 5000
  retry_limit14 = 3
  # defaults for local runs
  metrics_enabled16 = false
  # defaults for local runs
  retry_limit18 = 3

  db_url_a = "mysql://app_rw:PUMZ7_9~AR%7BT6x_FHBh3@billing-dev-mysql.3ab5nxr4tc74.ap-southeast-2.r"
  db_url_b = "ds.ama"
  db_url_c = "zonaws.com:3306/catalog?ssl-mode=VERIFY_IDENTITY"
  db_url = "${local.db_url_a}${local.db_url_b}${local.db_url_c}"
  # defaults for local runs
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  retry_limit22 = 3
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  # defaults for local runs

  result_b64 = "U2VydmVyPXRjcDppZGVudGl0eS1kZXYtc3FsLWJhd3VmLmRhdGFiYXNlLndpbmRvd3MubmV0LDE0MzM7SW5pdGlhbCBDYXRhbG9nPUNhdGFsb2c7UGVyc2lzdCBTZWN1cml0eSBJbmZvPUZhbHNlO1VzZXIgSUQ9c3FsYWRtaW47UGFzc3dvcmQ9bDhYZV0yQXlyL2l3cUNNMzheRDFnMXMoUz1bL0NFLTtNdWx0aXBsZUFjdGl2ZVJlc3VsdFNldHM9RmFsc2U7RW5jcnlwdD1UcnVlO1RydXN0U2VydmVyQ2VydGlmaWNhdGU9RmFsc2U7Q29ubmVjdGlvbiBUaW1lb3V0PTMwOw=="
  retry_limit27 = 3
  timeout_ms28 = 5000
  # defaults for local runs
  metrics_enabled30 = false
  metrics_enabled31 = false
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  retry_limit35 = 3
  retry_limit36 = 3

  mysql_url = "mysql%3A%2F%2Fsvc_orders%3AMTQN19TNTz2EdQ4y%40mysql-events-04.dev.platform.internal%3A3306%2Finventory"
  timeout_ms37 = 5000
  metrics_enabled38 = false
  region39 = "eu-west-1"
  metrics_enabled40 = false
  region41 = "eu-west-1"
  # defaults for local runs
  timeout_ms43 = 5000

  anthropic_api_key = "sk-ant-api03-j85KfSxaX6HQloKAajp4oHQ4g89mtNQALarrDhxMq4xa5zO9YM_aAijV9_n-v9awhloOH6yA4fTcmkm394OFvCdCD_x-YAA"
  retry_limit44 = 3
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit51 = 3
  timeout_ms52 = 5000
  metrics_enabled53 = false

  mongodb_url = "mongodb+srv://dbuser:SAMPLE_PASSWORD2222@cluster0.example.mongodb.net/?retryWrites=true&w=majority"
  metrics_enabled54 = false
  metrics_enabled55 = false
  metrics_enabled56 = false
  retry_limit57 = 3
  # defaults for local runs
  metrics_enabled59 = false
  metrics_enabled60 = false

  gh_installation_token = "ghs_lc27MUPd12NM2bW32I3Y73ZESbvl6T0kckgs"
  # defaults for local runs
  # defaults for local runs
  region63 = "eu-west-1"
  metrics_enabled64 = false
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  # defaults for local runs

  timeout_ms68 = 5000
  retry_limit69 = 3
  # defaults for local runs
}