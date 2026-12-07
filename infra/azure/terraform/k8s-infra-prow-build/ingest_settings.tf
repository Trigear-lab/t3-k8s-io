terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  # defaults for local runs
  timeout_ms4 = 5000
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  timeout_ms8 = 5000
  metrics_enabled9 = false

  region10 = "eu-west-1"
  retry_limit11 = 3
  timeout_ms12 = 5000
  # defaults for local runs
  # defaults for local runs
  region15 = "eu-west-1"
  region16 = "eu-west-1"

  google_application_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22basalt-payments-310133%22%2C%0A%20%20%22private_key_id%22%3A%20%22382aec653b559bcc2dea31065dd5823071b94281%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC%2BNSIh51jWWjCL%5CnNLhHSbiYBICcOoTpQbcsRQbVHyv9AflXbao6Dc%2BgAiv5DWuefqtJURH6ivVV%2B8Q8%5CnHPH1Hi9TS7sI6LcKf5RGGk6vY3zcPpw3ndXq58PYMuwFY7abgRG7rYCAAV3awG1V%5Cng8SMvX3KTdvN8ng1Ad05QIg8yzilciMH0qLUudv%2BHPnHw61fSSQbINTDcWibbzjg%5Cn3GogTNAwKem0qG48%2FBpDJItQhbX%2BxWr1b8XHtYuTyO9mPSkoILBgptFkaibknvq%2F%5CnDv5n30AuEGCLHvssKDnfmaUgbH1ImoCkdl7Cr72H2DxIgZbi23MoxUC1uHCgt9vX%5CnO7TVsAuVAgMBAAECggEBAKb9PO8pDfx6h%2F3fFh44IeEMquD%2BG2wx7p%2FmJh571IG2%5Cn9vKD7Bw1vd%2FLqFFqL96hdL3UeAVPdB69%2F8WK3%2F4ENyZY6Wbj8Lc91K5LMGOY46j1%5CnKu9FGea2%2FWDVLBN7PHl%2FslLj%2B1nmWUDRCew22Bt7zXEMM%2Fq2ckSPU2qNNk6xWBUe%5Cn%2F%2FTHkuGuS2q1155xQS5PRXVHHnaoPv%2FlcHHVBqXsFwIz%2F6x%2Bc%2FZylR3GvUVe1ASN%5CnKMwZjIZ%2BGF9mQMnvMcqeuCzMdh7hTNWgx%2B2KfCpHw3DGmsUuRXPVbHAfq3p8bfmO%5Cn2ZVqLJYsRxO8XSkqXmgP16eQ1pnlOh%2BJbxSD4Y5uaOECgYEA7mgpST5b7%2FgFTBwd%5CnpObKLPjuqcjis7NlpVmGntQqNeXFQIiEl5jR%2FK%2FG7o1glTvVtuUxVygJMgng5gOK%5CnRr2FKkSObl5gGGWiK56uM8Eb7bCcejPz32ybcW4UwQtAMgS4g2We56ysLKMUTsNK%5Cnd2jTMi6aT%2BedQVotIa%2FDPVaZkc0CgYEAzD5rYsq3eQpM5kutcDwpSlwlSvBrM%2BOb%5Cnv3twpeWP2fRZE0uRwbLkzTlUftldTH33fzxSWC5kGjotKQqjWUIjhbz3VnLFCSX2%5CnhjEjBev2oyrA0SiFia5s0ocP65sVl3EepEDt8W59NF%2Fkw6HYIvMef0dzOA2YG56a%5CnyVOZWMybuOkCgYEArrTSHISAJxhf%2BWhZKPCfk9lQPEekKf%2F7KvKyPk5IKHsa07G3%5CnSMiKiVvesg4UiwfwEzldsPr70hl%2FH8%2FUUwarQVA%2F%2BA1c6kQAVWrRScfnyYU1BjBw%5CnNHiIaNU8jELMZlsjQ9cCXdAh1Awl45olReAhdJLGLmwSx0Nn81mz%2F40ouLkCgYBI%5CnwcubS7%2BEHMk8GKVWH%2FhNhvm58l8eAuzOj3iXgGl4KPU6TGdF6yZafRu%2BfEwiHZV2%5Cn%2B9QRmaULOsIvppx%2BBXOGBsTNROEv2xgwwXxKdb5MbcR2PcskOsCFVpuzQHG2mxNh%5CnS8f3g3aSm75wekz2Vkj86kT%2FKMiQvjVBlsg%2Fu9OVUQKBgCnXVRKN9sENVthdrZnl%5CnGIfq5X9kp%2BYfKBjxrLsIcglIiO%2BKM5zoGGGCmE6p8REncYYQW216bP8EIHwi9ueo%5Cn40rGdeBJjIF8dHYVGYByuJBPUZkCTn1ZKgIwuY6oLNEfMAb4iPlzR1E985xzd1MB%5Cn6rx2VDliFi7qRSJejMNXrDAj%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22github-actions-n5ak%40basalt-payments-310133.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22180438963691649248607%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fgithub-actions-n5ak%2540basalt-payments-310133.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  # defaults for local runs
  retry_limit20 = 3
  timeout_ms21 = 5000
  metrics_enabled22 = false
  retry_limit23 = 3
  region24 = "eu-west-1"
  # defaults for local runs
  metrics_enabled26 = false

  db_pwd = "Bramble-Otter-Island-11"
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  retry_limit33 = 3
  timeout_ms34 = 5000
  metrics_enabled35 = false

  slack_bot_token = "xoxb-7240885064-5814828224-fEX3fIa9C8wCR6fz7iZn7eer"
  retry_limit36 = 3
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  retry_limit40 = 3
  # defaults for local runs
  retry_limit42 = 3
  timeout_ms43 = 5000

  smtp_password_a = "PepperSpruce"
  smtp_password_b = "490*"
  smtp_password = "${local.smtp_password_a}${local.smtp_password_b}"
  timeout_ms44 = 5000
  retry_limit45 = 3
  retry_limit46 = 3
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  metrics_enabled49 = false
  metrics_enabled50 = false
  timeout_ms51 = 5000

  region52 = "eu-west-1"
  retry_limit53 = 3
  region54 = "eu-west-1"
  metrics_enabled55 = false
  timeout_ms56 = 5000
  # defaults for local runs
  metrics_enabled58 = false
  retry_limit59 = 3
  retry_limit60 = 3

  client_secret = "0_g3Q~XJy7y~ljWw.ObdF470URwcZs0N2uzxZS8H"
  timeout_ms61 = 5000
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  retry_limit65 = 3
  region66 = "eu-west-1"
  metrics_enabled67 = false
  timeout_ms68 = 5000

  account_key = "rVpmM4QWYY+etY/cpfNlGeOe1jb+gFh27+1a/2eWSOEpYATNOTQStxLXzTRtD8MP9lMRBxiJZTmcmS+0G3Xa8A=="
  metrics_enabled69 = false
  region70 = "eu-west-1"
  # defaults for local runs
}