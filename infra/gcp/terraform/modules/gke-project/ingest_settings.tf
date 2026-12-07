terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  # defaults for local runs
  timeout_ms4 = 5000
  retry_limit5 = 3
  metrics_enabled6 = false
  timeout_ms7 = 5000

  db_password_a = "Will"
  db_password_b = "ow2024#"
  db_password = "${local.db_password_a}${local.db_password_b}"
  retry_limit8 = 3
  # defaults for local runs
  timeout_ms10 = 5000
  metrics_enabled11 = false
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs
  metrics_enabled15 = false
  retry_limit16 = 3

  retry_limit17 = 3
  timeout_ms18 = 5000
  retry_limit19 = 3
  retry_limit20 = 3
  region21 = "eu-west-1"
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  # defaults for local runs

  claude_api_key = "sk-ant-api03-5Ei0Lw-3166Lgam7GhgzmORYo8scZf30br9-IlL3NCIDjvUz554PH1oBkXwAFM5zlHRpde6gieXzjYzu8NdxDcfNW-K62AA"
  timeout_ms25 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled28 = false
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  retry_limit31 = 3

  client_secret = "NWV3Q~-w0cAZx4eXRHXRTkeiUsSCn4uE12umZz~5"
  region32 = "eu-west-1"
  # defaults for local runs
  metrics_enabled34 = false
  metrics_enabled35 = false
  retry_limit36 = 3
  # defaults for local runs
  timeout_ms38 = 5000
  metrics_enabled39 = false
  timeout_ms40 = 5000

  # defaults for local runs
  retry_limit42 = 3
  retry_limit43 = 3
  # defaults for local runs
  # defaults for local runs
  region46 = "eu-west-1"
  retry_limit47 = 3

  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"nimbus-analytics-868228\",\n  \"private_key_id\": \"6b1ff93d6559a7ca4372312e90176606867ecaf8\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDs4geFmTO21u0R\\nKe8JLHpjNNOCIJ3TbjhrCFQY1KtculTgPtdq/y/AcC8wTAmsC9wk0Uks6qcEbZO6\\nyDMEINQrQhSqiI8+qJDviEYhJT7N4tqq/Wneq1rILDfVn1LRziVmnpKvTJU+45dE\\nz9jEb3xxlJovI/+Gr1nxyb84gpPfHY2yTj4qMLDjunDReQl503f6JkqsbUq9tr4F\\nkgQLN+DD2QaCWJlsKE68ISRyb+CdeIKvW0acuHFAKKZJprn/k/goGJd+UYo4fxIa\\n7DUQ0RVrRjSin7pfhs68LvVRatLh93EjPvEX53ku9lfIxyFuPAz2949UuowwwmVF\\n+/GFQLyBAgMBAAECggEBAJjLnzB0xp+8eMQmeVJAh10wePGp2kPEB846XAx8OWCh\\nrBfNUSRqIEIP2tBba623JLP27y1y2nKHv8+uTQHvrwuMH0p0tXkkQADRtPKyVJV3\\nK7c5qK2BeBhANW+syj4cq5FK3bEHRAmBwlQXgWoLw4h74wxfOvaEaw8EJDzuNTWn\\nW8oNbTdCwNKF5VvsbR3rC1MIAjzLOyr9baG8ojZAS0W+e5dMtJ5c3BSex9yHlkz6\\nP910rIG1uzoG025Jdy+Oziflfng5ErpgNz4Ukefq71gTP6TXvDGzILjvnacZTdWM\\nX3D5zTNkO9s9QMqWl0uqM29k93uy0liqZZvcTpnO/jECgYEA9+ajZPkHc24h+2Jq\\nQhYXyHCxTHOpXXjZaMg6MSIkPC2fb2/v5hhxW7XiYMYMBuuDU07BCqHU2m9sAQYz\\nM0Cgkf17ipqpBYDdz2TxoQJLAYPjZa1+9xFH7qubWuG3gDgFUxZQRQRIJVhcPUen\\naB5ezwobDyuCvLHGsPUvslFBuGUCgYEA9J89e9Yo3sMQYklGw+MfoWC6rrQHo0bo\\naVT+5lOHpvLI0MqxioKPXAAFRFc3rgp9xrpBpjETVw+DA9yTH3/IMTEEQ7Pl+tQQ\\nBly9lvd2xFRgQrcMAltWIiC+Y/i1d5NHAjpLn2swDJ5LNRjBMT8840VwLINjXTZx\\nAtQW97BG++0CgYEA4BMDQjOuvnGgGb/dWBrsKGtkdzxcrHad3Y6OuvanVhXO9UVy\\nzMLvQ/xlwR+Co4ahz91xtBCPe1oXf92AziTufsdmseQWPzk6RUpy9hxCe/4gvzlR\\neDWQlXVcGYvI+AarGW0j5R53r/nsdh+cfApnnDEAQHgN1k3C0RTupfm4s9kCgYB2\\nqoj4+fr5lUbtZv6dKCC/+FyXQ14xJsS31DOTKBI2OrCQGMPnnU5OIvRrIqQwGYbK\\nULBoHoZzRWMZDHeSYDqNImofLbXy58yeSX7vLTzAIO5Rbtq0ifpOs/OoK45cY2We\\n/wiQXT8B4Ag7ybZuXW78EUNJVLNvFGneJWS+4xSMQQKBgBw+F1lP7tuodB7iVlnC\\nMc/zyznzoHtVFid3ONNeT0/1H4/1B4tc53sc2NNlDquL2iKwQ3+lyreNVZVHG8Ij\\nshXNcO+K0WM0qAv5Xahdd402CDfrBBAEcJVTQAeJoKSSYpqAgH+rmwtvhvdPWuZP\\n8U7irxEg9E2+v7TmerEC0dDu\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"backend-api-8nt1@nimbus-analytics-868228.iam.gserviceaccount.com\",\n  \"client_id\": \"126570586293269358774\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/backend-api-8nt1%40nimbus-analytics-868228.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  metrics_enabled48 = false
  retry_limit49 = 3
  metrics_enabled50 = false
  retry_limit51 = 3
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  retry_limit54 = 3
  region55 = "eu-west-1"

  github_token = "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"
  timeout_ms56 = 5000
  # defaults for local runs
  region58 = "eu-west-1"
  metrics_enabled59 = false
  # defaults for local runs
  metrics_enabled61 = false
  region62 = "eu-west-1"

  tls_key = "-----BEGIN PRIVATE KEY-----\nEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAM\nEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAM\nEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAM\nEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAM\nEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAM\nEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAM\nEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAMPLEDONOTUSEEXAM\n-----END PRIVATE KEY-----"
  region63 = "eu-west-1"
  # defaults for local runs
  metrics_enabled65 = false
}