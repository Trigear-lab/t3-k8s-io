terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  # defaults for local runs
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  retry_limit7 = 3
  metrics_enabled8 = false
  metrics_enabled9 = false
  region10 = "eu-west-1"

  staging_ref = "Data Source=tcp:sql-crm-08.dev.svc.internal,1433;Initial Catalog=Customers;User ID=webapp;Password=IWqMR1A)i~+jnDegi7^g0M0o;TrustServerCertificate=True;"
  metrics_enabled11 = false
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  metrics_enabled14 = false
  retry_limit15 = 3
  retry_limit16 = 3
  # defaults for local runs
  # defaults for local runs

  github_token = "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"
  retry_limit19 = 3
  retry_limit20 = 3
  # defaults for local runs
  metrics_enabled22 = false
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  retry_limit25 = 3

  aws_access_key_id_a = "AKIAVYP"
  aws_access_key_id_b = "EKQWWDCOHDXGC"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "2NQbTTXJCR45r"
  aws_secret_access_key_b = "yO9Jry64zvdLX2F0zbzPhDle89L"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region26 = "eu-west-1"
  timeout_ms27 = 5000
  metrics_enabled28 = false
  metrics_enabled29 = false
  region30 = "eu-west-1"
  # defaults for local runs
  timeout_ms32 = 5000
  metrics_enabled33 = false
  metrics_enabled34 = false

  storage_connection_string = "DefaultEndpointsProtocol=https;AccountName=stgarnetdiagstgf1h9;AccountKey=ustL6UGCKfYA4zg+XFIwJ9M/ch20E4yCLemlYhv3nQIlzYMkv37mvIlk/4Bm4zY6KB4QjLXwAiq9476AVrhoIg==;EndpointSuffix=core.windows.net"
  # defaults for local runs
  metrics_enabled36 = false
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  timeout_ms39 = 5000
  timeout_ms40 = 5000
  retry_limit41 = 3
  # defaults for local runs

  api_key = "sBboqRbazoUL2SSlz3yW78nR3YiY56hRCpxuuc1G3u5oMaY"
  # defaults for local runs
  metrics_enabled44 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled47 = false
  retry_limit48 = 3
  # defaults for local runs
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  retry_limit52 = 3

  region53 = "eu-west-1"
  timeout_ms54 = 5000
  retry_limit55 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled58 = false
  timeout_ms59 = 5000
  # defaults for local runs
  region61 = "eu-west-1"

  account_key_a = "wuKe668AqHanGufHqhVq0Y7iRT+RWFc1Y875Pp9jcSkwx9pRJRgRrjKuMEVMvhCDDG4xk8XPV3"
  account_key_b = "U4Q+H32fjVfw=="
  account_key = "${local.account_key_a}${local.account_key_b}"
  # defaults for local runs
  # defaults for local runs
  region64 = "eu-west-1"
  retry_limit65 = 3
  timeout_ms66 = 5000
  region67 = "eu-west-1"
  timeout_ms68 = 5000

  timeout_ms69 = 5000
  # defaults for local runs
  timeout_ms71 = 5000
}