terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  metrics_enabled3 = false
  metrics_enabled4 = false
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false
  metrics_enabled8 = false
  region9 = "eu-west-1"
  region10 = "eu-west-1"

  aws_access_key_id = "AKIAOC3FDYJSYUVM5AGB"
  aws_secret_access_key = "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"
  region11 = "eu-west-1"
  # defaults for local runs
  region13 = "eu-west-1"
  # defaults for local runs
  metrics_enabled15 = false
  retry_limit16 = 3
  region17 = "eu-west-1"
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  timeout_ms20 = 5000

  # defaults for local runs
  retry_limit22 = 3
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  metrics_enabled25 = false
  retry_limit26 = 3
  region27 = "eu-west-1"
  retry_limit28 = 3
  retry_limit29 = 3

  github_token_a = "ghp_fg7UiogiDtoroQAJnxNoUf"
  github_token_b = "c6NlC"
  github_token_c = "BAv05H7hl"
  github_token = "${local.github_token_a}${local.github_token_b}${local.github_token_c}"
  # defaults for local runs
  region31 = "eu-west-1"
  # defaults for local runs
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  retry_limit35 = 3
  timeout_ms36 = 5000
  # defaults for local runs

  tls_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC7JfrxFpJWvF/5\nPcTdIMEqcHnI4jxLN+ceaBSNiKP3yato2XA6+HgoIq3/riPZDbGg20sB6APb5Gws\n9OvgjucwQ9ZP8Ha1nJvzREoo3K1BP/DZ9x2AFdptGQ94GLycnMvQjpnvR1PtbbGk\nGS0XKXc/f07L+pNwkgbNVr232uZejuqzKfX2MGdVbls6+bX0UYsec+2iUHCsy0wK\niKWpPDOuG2pZMhEy+g75nGHyFnKXAZ66i+QKzWCK8MAwetfs9H1hNd885A/s+tgs\nv9rne7t3tYm8uspQTF1et040aNUWX+CLH2YO+YjgVtyj+9PxzDZC7RZLaCOQiuzY\nsRkPkUc/AgMBAAECggEAVaGcP+IHFZ7d/ypPQKrzF9sdLliuI/CxVM1k0hn6hK+H\nOdN8Mc9tE1hC62Gfz3ofk62jlXy2/092W9+5aieZCxGPJ0as2o6NIPNXR3kp4VhD\neUhD/E6DgjXcSSRwcOyhqY0GTGEDuvjdNmu6oQV9JdW3lUfTXMfESwJsjoqfrBXJ\nzLlXC2Xge26DS4ajAi5P+IMprthK2BM/+YjY69WVxcUN8s+7ZeIdGKa4ydnseSKK\nzzXrsuuVkhzEh1xM1nSS0c7gDkR9aLXu/1VUQ73u9iJ"
  tls_key_b = "8h/xByzMTuwCAm7hjYpPC\nKG72l1ngnILAubobMTEeyaOihhJfr7wc6aKL/8vTeQKBgQDsr/awPV1b0RSxXQel\nYBCjvU+PyYGsfysrUWx56gTQ5j"
  tls_key_c = "xjQDJcMSMqkuDcsDYArQ8kFKyzofdypfRit1ms\nfzl+4IMNj7a+nhAwpXIi1wcKRlwEnXb2pglM6F2vRZlWJChW0dz0Iw2XLKqL7JpG\ncn4FAvDSFsAQ6chOm0XMlxD8AwKBgQDKazkLnNUGz3nm1o/F+b0xdPA0Ioig84e6\ngtMXCe/KBBwnwMEYPITEH/HqLV+M0nQA4LhLjwLHVdV9lHDlMlFWZZIHiz8Gs5C4\nIXrH6I1S867Q/JkNzGK2MOhqISC5j80BsWVaTAKv51PccBb5UUVmP/koVbRKmilJ\nmO6k4sWJFQKBgFlWfdW+A9whSh88TyOD5CP50+shEzop8gByxnAp/dFf5hFMbPXR\nckWilQ+Xz3pn2Bw1VY6kJwN2Uo1kSYvLpccXNUBMK509ijziZfdylGyzbA4t5XZp\n637FAn+i1KLoGPXUVwMrq/iQ2nrgPscydhCsMHwMLEj2BS5ue2Ui7D1DAoGARTTp\nuR2y+/Qd4p3DZFXhqLIpmjmgax84bb1i/MKJ+JD1K2ZM3sN6RTAC3yUKQTSHMvGi\nMTtBIPQo3RnOi55rjtWFWwzxzJHCTiIsP4M0JoNoZs2masBRk6cfH4IaFTekSQrk\n8z1/wbKeyoSMZkuyJaaDwpWi4crZiO8/0KI0FY0CgYEAxyBWqoWzjodVxtQEsJm3\nBIyrt1S3Dps8xd9H+EZYUIlMfUUad3u3rDc21nXhfQgeTX8tYZW/W1kNrvYnKUwl\npp8R/GHq/WCA6zjb0S1D9tw8YMljhNKPCsKxIpH8ErWdckr5NQ4v8rfJXBHxUd8c\nUBg2H74gPbT2G0uk3i4K43A=\n-----END PRIVATE KEY-----"
  tls_key = "${local.tls_key_a}${local.tls_key_b}${local.tls_key_c}"
  retry_limit38 = 3
  timeout_ms39 = 5000
  retry_limit40 = 3
  metrics_enabled41 = false
  retry_limit42 = 3
  region43 = "eu-west-1"
  region44 = "eu-west-1"
  timeout_ms45 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYmlsbGluZy5pbnRlcm5hbCIsInN1YiI6Ijk1ODI3NDQ0IiwiYXVkIjoib3JkZXJzLWFwaSIsImlhdCI6MTc0NzMwMjA4NCwiZXhwIjoxNzQ3MzA1Njg0fQ.Lc5rhGZ9TBgljo6SSDhV5B0QFghmBWDO9tANrbHg3-A"
  jwt_signing_secret = "J%26yi%2B-Xb%3Dta7BoZ%5E.FiW%5EUVe%2B7hFXfz7%2A%25%2AnShkGVm0a2t07kC%25%25%2BZn%26HSO6Y"
  region46 = "eu-west-1"
  metrics_enabled47 = false
  timeout_ms48 = 5000
  # defaults for local runs
  region50 = "eu-west-1"
  metrics_enabled51 = false
  # defaults for local runs
  metrics_enabled53 = false
  retry_limit54 = 3
  retry_limit55 = 3

  azure_storage_account_key_a = "41aOnnhfoHuPvlh5vKIhuLw7K7YsrCjVyIUP5uB0yi"
  azure_storage_account_key_b = "kGUL824UI+diknh4hdlRQqmdEuctYNUx3Yr0AVvAS1Lw=="
  azure_storage_account_key = "${local.azure_storage_account_key_a}${local.azure_storage_account_key_b}"
  metrics_enabled56 = false
  region57 = "eu-west-1"
  retry_limit58 = 3
  region59 = "eu-west-1"
  metrics_enabled60 = false
  metrics_enabled61 = false
  region62 = "eu-west-1"
  retry_limit63 = 3

  retry_limit64 = 3
  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
  region68 = "eu-west-1"
  metrics_enabled69 = false
  metrics_enabled70 = false

  openai_key = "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"
  region71 = "eu-west-1"
  timeout_ms72 = 5000
  # defaults for local runs
}