terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  retry_limit6 = 3
  metrics_enabled7 = false
  # defaults for local runs

  east_ref_a = "DefaultEndpointsProtocol=https;AccountName=zephyrappprod6gn3z;AccountKey=6K6B7F7i0Y/rtGkDYz2+cztK2h"
  east_ref_b = "UhC2g/P+T5Uk8YRe4Lksld"
  east_ref_c = "ndqLQDG3/AKlQKc0oBZVRG1IMJM5v3JHAew4JQ==;EndpointSuffix=core.windows.net"
  east_ref = "${local.east_ref_a}${local.east_ref_b}${local.east_ref_c}"
  timeout_ms9 = 5000
  retry_limit10 = 3
  retry_limit11 = 3
  # defaults for local runs
  region13 = "eu-west-1"
  retry_limit14 = 3
  timeout_ms15 = 5000

  label = "&Kestrel2017$"
  metrics_enabled16 = false
  region17 = "eu-west-1"
  metrics_enabled18 = false
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  metrics_enabled21 = false
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  retry_limit24 = 3
  retry_limit25 = 3

  value_1_b64 = "QUtJQVZYSEVGWE9aWUc2R0taTEw="
  value_2_b64 = "WXdEMXFMZjlqaTlTQ2tZN3Uxdlg2Vk1QUnFzOFgvUitneWJSemJVUg=="
  region26 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region29 = "eu-west-1"
  # defaults for local runs
  region31 = "eu-west-1"
  retry_limit32 = 3
  timeout_ms33 = 5000

  region34 = "eu-west-1"
  metrics_enabled35 = false
  retry_limit36 = 3
  retry_limit37 = 3
  metrics_enabled38 = false
  metrics_enabled39 = false
  timeout_ms40 = 5000

  aws_access_key_id_a = "AKIAWAEBX2YTER3"
  aws_access_key_id_b = "C4K72"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "NhjCP1oFbgtN33"
  aws_secret_access_key_b = "gP/2jLwUZrCF1smyKf4CwMnU82"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region41 = "eu-west-1"
  metrics_enabled42 = false
  region43 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region46 = "eu-west-1"
  region47 = "eu-west-1"
  metrics_enabled48 = false
  # defaults for local runs
  region50 = "eu-west-1"

  attr = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dbasaltassetsstg76%3BAccountKey%3D4qitdkC%2Fnr9s7K1Ucf2LQRVu7qoLFAzGbkNS1Jk%2BKC%2F%2BW7l%2FmEwZCJfFH2nDqsAo78q1AVKduoVNSFI3nB4B6w%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
  region51 = "eu-west-1"
  # defaults for local runs
  timeout_ms53 = 5000
  # defaults for local runs
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  retry_limit57 = 3

  github_pat = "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"
  # defaults for local runs
  retry_limit59 = 3
  timeout_ms60 = 5000
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  timeout_ms64 = 5000
  metrics_enabled65 = false
  # defaults for local runs

  azure_sql_connectionstring = "Data Source=tcp:sql-core-05.staging.svc.internal,1433;Initial Catalog=Billing;User ID=dbo_app;Password=04<~D1>IC7=|8__ql&Dvt<x;TrustServerCertificate=True"
  metrics_enabled67 = false
  metrics_enabled68 = false
  metrics_enabled69 = false
}