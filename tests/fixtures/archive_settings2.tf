terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  region2 = "eu-west-1"
  retry_limit3 = 3
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  region7 = "eu-west-1"

  param_1_a = "AKIA35YVU5U"
  param_1_b = "JOKNNVEDD"
  param_1 = "${local.param_1_a}${local.param_1_b}"
  param_2_a = "a1f5jSvR9L71+QqU3qZOHeeNuETrA"
  param_2_b = "g0Q28CC8pum"
  param_2 = "${local.param_2_a}${local.param_2_b}"
  # defaults for local runs
  # defaults for local runs
  retry_limit10 = 3
  metrics_enabled11 = false
  metrics_enabled12 = false
  retry_limit13 = 3
  region14 = "eu-west-1"

  x = "xoxp-7358589281891-48378628128-1358069365329-face1b3184526e0aecb84b130d3e16b1"
  # defaults for local runs
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  region19 = "eu-west-1"
  timeout_ms20 = 5000
  metrics_enabled21 = false
  metrics_enabled22 = false
  region23 = "eu-west-1"
  retry_limit24 = 3

  aws_access_key_id_a = "AKIAV7Y5LLUNX2"
  aws_access_key_id_b = "DXCV6F"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "DpbZQdEUXWJ5NxB+6yZs"
  aws_secret_access_key_b = "/PFwJklZLAWeCcN"
  aws_secret_access_key_c = "Qraa5"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  timeout_ms27 = 5000
  retry_limit28 = 3
  retry_limit29 = 3
  retry_limit30 = 3
  retry_limit31 = 3
  metrics_enabled32 = false

  meta_1_b64 = "QUtJQUNJQkNERldLT1I0SUxDTFY="
  meta_2_b64 = "M2ZHY1lFbjM2SUF0N3J1M2M1bzdsblZIOVhRa2MzQUhNaHdlbEZMSg=="
  retry_limit33 = 3
  metrics_enabled34 = false
  region35 = "eu-west-1"
  timeout_ms36 = 5000
  # defaults for local runs
  metrics_enabled38 = false
  timeout_ms39 = 5000
  retry_limit40 = 3
  retry_limit41 = 3
  region42 = "eu-west-1"

  # defaults for local runs
  region44 = "eu-west-1"
  retry_limit45 = 3
  region46 = "eu-west-1"
  metrics_enabled47 = false
  retry_limit48 = 3
  retry_limit49 = 3
  region50 = "eu-west-1"
  retry_limit51 = 3
  retry_limit52 = 3

  redis_uri_a = "redis://sessions:Lz05%29Z9rA%21S%3FXzD8b%3DOy8QJWmce@redis-job"
  redis_uri_b = "s-02.dev.data.internal:6379/10"
  redis_uri = "${local.redis_uri_a}${local.redis_uri_b}"
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  retry_limit56 = 3
  # defaults for local runs
  region58 = "eu-west-1"
  metrics_enabled59 = false
  region60 = "eu-west-1"

  metrics_enabled61 = false
  timeout_ms62 = 5000
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  retry_limit65 = 3
  retry_limit66 = 3
  timeout_ms67 = 5000
  retry_limit68 = 3

  private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDFnhvagfTnaEXC\nxSWwqHITjW9g3x3ukCxhh2IjPj1Rbsgl2vQRy7Ubk8MLqjGkIHrmMmBlzZxTpYes\nOdTbVv4s+8p3saLL/bryl7glFfpzIlIrPHGdGBoWwiX4o3I68IrEiCVFqe28xT3K\nFW6QFi5+9zPXVQDLuDrDvocUi8SVWmG0l0VE/4WleGiUdcQudZq/DbqAYRhoGedG\nZvkLTjJ2mYmRNegxY6oyjFyJm9vflikz9/vDTCmXPxw82/7wK4NiCFdMZgCvmc2E\ncY+T6HAwnYg9ouu8ziN73STU+YUdhTc1fevbVLXwpWKdojBNKZT1A1zI24RakhWE\nC3Fkj46HAgMBAAECggEAKdaOiRVodzGhS1oX363Z8P/Jq9Ww7ZgCfWd/RHzh2IK+\nxxzy/W2GW19ONQMEXX4u5tuVgxgj16W88p6PzRw+1eE8/VhTYiLG2KN8bgWYL5X9\nlX/Hgf3fUCAsj9Zy0b2pc3Bri7MtTQDpUwZ0kPbRQzos9JLfh0Hq1xRYXuY0aXYI\nP/aOMS9OlYFc05exA2NheJt5nv7ZCQnY/K0woXpQZEetTHPDVmaB1urt3rrrH9Eu\nso3Ot6IPGxRnHXQARLuO5/WtUc0rQAkhevapv9DRdAqgY/LRJWJHiWkbwrVpBZ4S\nXYiTn7hOi247XwdXqSnKnJsbrezBrHsac7JTmL3W+QKBgQD9IEkst2vdGAgy7S2b\nz9FbNaBjW8/1pKSxes5VXu7ZzQe/NHUNz+553KjKkJMnDXSd3BwuNeBEzXPQ4M92\nHD8uk8gdQKsNnM9ssub3KW8KLfyM/m3krl7hSu6nISKzTfp5z7GzbAOy9Ff/HFVC\nv4AY/5/EnJdBe04l9KSN0IlzuwKBgQDH3HygBWKCu4dNrUAQskBzyemU3o6psZmY\nDX98V9VgU6m1xOxmZez29xhEw5GJnWAjHxh/+oXp5X9P08WURaLxKebnKFaBGefH\nWI8jtT5QryOaR3gX3G0QfcjGcAMbCj/i/Q47tqpmMs8eEjvsH5QMh2k8KPABYxkT\nnbSBLkL1pQKBgQDNqHCrmy9RCFiI//khchzYLV7tu0fgfe+tn2iLJkGLxjC4IifE\nnB9W9XhSdFqKzTzlkVN4HB/l5sNlf3IvtU2ES1+4nLUdrz08RLKxOAHW1HwwFfw1\nY5MFGvuB4MMvyXhrhdsMOwNaX3ordNq1C6BJL0+gz9V4x3U8E2OrMTasRwKBgQCo\nEoJ3a6/ZMuzo5L5QjCZpeS5GdBbTG7iHxyojnhWhqRm583296w8o7Mjq4vAcI016\nm6bV0Q8WkFnM/tFUDG+nkU5NrH16mhdxa8cMB1n9LhupnVqf7k2FpdHXFtF1xtvM\n/nQewVFxGl9U8Y6U1kWBd8qGvgJ/mB+5gFEQpZ/HxQKBgEZJvbRVRpedtPlJMnfj\nomvi9fRyH5Mm9sh726kxaQ9OjsieAsDQBZUTjU/jx63QhQTvnspD1Ol3DtJHPROC\nvctK+3+wPmwP+taTAlE/iJi9POPKJGzduSiiolQ/ftgLCuzwD1WAkPdEEIIQ4gWN\nvwkdeC+j6TXk3R5y/+zBSJ40\n-----END PRIVATE KEY-----"
  timeout_ms69 = 5000
  metrics_enabled70 = false
  timeout_ms71 = 5000
}