terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  metrics_enabled3 = false
  retry_limit4 = 3
  timeout_ms5 = 5000
  retry_limit6 = 3
  # defaults for local runs

  ctx_value_a = "?QuartzGlaci"
  ctx_value_b = "er2027="
  ctx_value = "${local.ctx_value_a}${local.ctx_value_b}"
  metrics_enabled8 = false
  region9 = "eu-west-1"
  # defaults for local runs
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  # defaults for local runs
  metrics_enabled14 = false

  openai_key = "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"
  metrics_enabled15 = false
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  retry_limit19 = 3
  timeout_ms20 = 5000
  region21 = "eu-west-1"
  metrics_enabled22 = false

  timeout_ms23 = 5000
  timeout_ms24 = 5000
  metrics_enabled25 = false
  metrics_enabled26 = false
  metrics_enabled27 = false
  # defaults for local runs
  region29 = "eu-west-1"
  # defaults for local runs
  retry_limit31 = 3

  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  metrics_enabled37 = false
  region38 = "eu-west-1"
  region39 = "eu-west-1"

  default_connection = "Server%3Dtcp%3Aerp-qa-sql-sb6ag.database.windows.net%2C1433%3BInitial%20Catalog%3DInventory%3BPersist%20Security%20Info%3DFalse%3BUser%20ID%3Ddbo_app%3BPassword%3DcGrYBfUUiSfL2pP%3BMultipleActiveResultSets%3DFalse%3BEncrypt%3DTrue%3BTrustServerCertificate%3DFalse%3BConnection%20Timeout%3D30%3B"
  timeout_ms40 = 5000
  metrics_enabled41 = false
  retry_limit42 = 3
  metrics_enabled43 = false
  timeout_ms44 = 5000
  metrics_enabled45 = false
  timeout_ms46 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled49 = false

  oauth_token = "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"
  metrics_enabled50 = false
  # defaults for local runs
  metrics_enabled52 = false
  metrics_enabled53 = false
  region54 = "eu-west-1"
  metrics_enabled55 = false
  metrics_enabled56 = false
  region57 = "eu-west-1"

  line = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"vertex-search-793259\",\n  \"private_key_id\": \"80dbab869be7b2a912ff13842240510bf1bb1887\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC1KFWWMxgGzb9l\\nWhD65TAfZvKAkh29faWwiJKXb6GKi+Ov7TFOFiT3DVYTux0VTnDaMlwcD1rzLbWk\\nghz8dzOfr08RcAqr7MbamPrl1bk+MmIfWoK+laQU62kKmzvSLx1f8IY6E7q9/C28\\nsM9duMJzoT2k4lcy6TV8kJI4rlsEHr1awE80eczqGs3VECETVs+LK6tiDdDSVBBi\\nA+Mvn+x+4JmYiQIPgX4P53W2QGwh3TlFeZwE63LfvBgQBmGerw+ppBCmpxiqAgWZ\\nSi6NUzgzk7aOMC/2k32eRdUKwwjBHW8SCryzsP5PA0OmcGtoD9FOTQUKBnKOqyyI\\nnk9Wx4whAgMBAAECggEBAKDt2tIaQ47PueYkU48+iDhtMKIsq0TJWKZxPKBQp5W3\\nXaXMNQ+kNmRNsZjHkTd7Pl9ne1HmBiqfAYzJlUxl7DM//iKEgMZoCeLpIYGJEg2B\\nno8xzZHWxzNaSS8F5ed6uUKgHe1711msq0jDXQNp/TvREjzmYQY2C7DDkVHO+cW2\\ntL+EKe6yx/vZ3LvnTI+nz4zCk6kz7k03eGWbD+30oyfOZ7Jqs+iYYF/khhNKhfkY\\nqf3C5PrZiZyCCezTEKhlD9iud1XgMEiW2xwNOhhzygpT3I//Lyu0qMzmD4CFUYVL\\nP0wj5lilMetFAGIiPtUSDa4DkoV7ZRD+qiFsoCG8iN0CgYEA7HcQM9qM7DNerpKl\\nngc89T17im8u2WC08Ql/gHV9EfHfgypLBt+jk3QBDd6mzGiuQxKa2TauM95xNyzK\\nO+KL9g8Yz4rnEgJiE703NkfQbrKkIHnfiOL636m6FlA6GV/0Hust/qV00sY7CwPY\\nnDAQnvz44ZHdMkx+TFbQgJ2vQDMCgYEAxB+WOjc7lIDaNIH378o73TY++5Y19Vdh\\nUTbGhXyfEccNsTDFpFG19ZVLv3B9/aYmTIJgUiaW9t+TjaZBODo7btlG/OXOtj+t\\n0tjAs79D4zaosxsXnI8XjGhzt48FZtk26BcxuGlfiv/pQANVM3JnvafR/hjwu0Sm\\n79Jfb4NzXlsCgYAZrdBfoTM+j1GP6bL8l1KiWzvoS6ytxJfBuUNUYu3jHf4k01n0\\ndCLiZ22Z4P0CI7gQ5ptUTWDblyN6V23a1P5YCUmreC0hwop+FEVDqsbSzqmOMU36\\nIpQV5+uicrHsgYQUO3vyNGucXBSbXJ6QT5PugBBTBrEbvjzU83SPExCuCwKBgHo+\\n/hLXbqnIDzr/cB3lPp9KOsPzAzsj9iL7M47s+PHJ0z0JG4iq7fJf1tFDOyUptWGn\\nOoa6SwsinQSEBs8XbQhRIrBsRgbPdnegZ60ioRw1a74IOxV5E8KPMOHPohxTdKgC\\nHRnHhKhNj4Q5D5h7zTIoMvphbVwtFKkTxizqELVVAoGABtYG6GjyYVvwEI/U3V8C\\nGrAUAoz1xUakaxgNnPX3EeTishmaAHbAL/WmW/CNb6KWgOhZAFLbP4vQilgRPeDJ\\nI7sES6o4dmXYvPvcZ0NSfTq1I5MZgb0FS0jEjuCtX9SKryhYFwHc73CpUOg1p7G8\\n3TtGutQvmWjcaXgZf8Dsziw=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"github-actions-kp28@vertex-search-793259.iam.gserviceaccount.com\",\n  \"client_id\": \"150142143579054684891\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/github-actions-kp28%40vertex-search-793259.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  # defaults for local runs
  retry_limit61 = 3
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  retry_limit64 = 3
  retry_limit65 = 3

  postgres_url = "postgres://user:SAMPLE_PASSWORD6666@localhost:5432/example_db"
  retry_limit66 = 3
  # defaults for local runs
  region68 = "eu-west-1"
}