terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  retry_limit3 = 3
  region4 = "eu-west-1"
  metrics_enabled5 = false
  metrics_enabled6 = false
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  retry_limit9 = 3

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJ4dloybHVMbUpwYkd4cGJtY3VhVzUwWlhKdVlXd3ZJaXdpYzNWaUlqb2lkWE55WDFaVlMwRktRVFZuZDFocVlsZHpTazBpTENKaGRXUWlPaUp0YjJKcGJHVXRZWEJ3SWl3aWFXRjBJam94TnpJMU5URXdOell4TENKbGVIQWlPakUzTWpVMU1UYzVOakVzSW1wMGFTSTZJalZoWkRrMk5UVmtMV05oTVdZdE5EQTFNUzA1TjJRNExXWTVabUprTXpaalptUmlOQ0lzSW5OamIzQmxJam9pY0hKdlptbHNaU0J2Y21SbGNuTTZkM0pwZEdVaWZRLm1fNmM2Y0x5a19UYm1qVVZ6NWg4Q2F4S3dnOTdHMzg5ZU55aFpreWgxMDQ="
  jwt_signing_secret_b64 = "ZWtHT1lAQXhKWjNyISshVHA5bFgqeFlFaExpR0t0dF85SUVlVzl3dF9WdHQkJnhKPXRyNFRnOF4mdg=="
  # defaults for local runs
  timeout_ms11 = 5000
  retry_limit12 = 3
  retry_limit13 = 3
  region14 = "eu-west-1"
  timeout_ms15 = 5000
  region16 = "eu-west-1"

  github_token = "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"
  # defaults for local runs
  metrics_enabled18 = false
  metrics_enabled19 = false
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  metrics_enabled22 = false
  region23 = "eu-west-1"
  retry_limit24 = 3
  retry_limit25 = 3
  metrics_enabled26 = false

  google_api_key = "AIzaMGalKlwf-aqF1uHAVKfhpBm6-D0hflELmAX"
  # defaults for local runs
  metrics_enabled28 = false
  region29 = "eu-west-1"
  metrics_enabled30 = false
  timeout_ms31 = 5000
  metrics_enabled32 = false
  # defaults for local runs
  region34 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  buf = "U8nr+ccNt5f3ceZfF5ARRL6p7He+vcPRGwts3K8DTlWX427l5Z96AyrmZW0eioqOEKnwlyFIRKULfErR8wSBhg=="
  metrics_enabled37 = false
  # defaults for local runs
  region39 = "eu-west-1"
  retry_limit40 = 3
  region41 = "eu-west-1"
  metrics_enabled42 = false
  # defaults for local runs

  aws_access_key_id_a = "AKIACWZXFLHVISWR"
  aws_access_key_id_b = "IUDF"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "ivT3U3lv4+eb"
  aws_secret_access_key_b = "aMPQbejgR"
  aws_secret_access_key_c = "esYL6RUpmJrSNrBqlUW"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  retry_limit44 = 3
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"
  retry_limit48 = 3
  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"

  x_api_key = "6A8AFA48A69DC9E31DCD77D6A0379A6FB9A9B0C47F3ED7214957FB43CE20E131"
  # defaults for local runs
  # defaults for local runs
  timeout_ms54 = 5000
  # defaults for local runs
  metrics_enabled56 = false
  region57 = "eu-west-1"
  metrics_enabled58 = false
  # defaults for local runs
  region60 = "eu-west-1"

  gcp_sa_key = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22prism-ml-194118%22%2C%0A%20%20%22private_key_id%22%3A%20%22402099e2e77068778ddbe11981a8d998c33235f1%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDOLSa%2FTr84yOia%5CnYxe0EvfPaV8bzCjM7PU4irULQWuOsf5G4ZpUaLXqs2JfQHoiERFCf%2B%2Fl%2Bmx1hutp%5CnT8Jr5%2FDiLlpixDwNuAuu4vEKeRgM7EB%2BnFIV9VI961aUp1M9jxx%2Fz2KIpes2ZRag%5Cn0%2Bn3TrTuR7qkugWmcg88DLKU9H1gFTxttx2ICuZFrZjzsqlu8Xzz%2FnCVnKH%2BfJp6%5Cnexi%2B8CBTIGDeWgw4ixZ2BJ9P27XgZOgQfKJBk%2Bt7F4sJW2sPY88jORodFZ2i8kOT%5Cno2RuP4iuiZvu6Z3Cyo0zJIax5wbq1QqimUx0vqH%2BItDD5UVUkrJWjheLAVYHE7vB%5Cnm%2BG6lRlXAgMBAAECggEBAI9dQBs446jVs0BfdUUHB4AXMkY%2FAYP1pVKKyPcpp2PT%5CnCxA4obreENlBoT7As%2BxqV8kY8zTEnJRgm%2BNfzb6AyrRMLReOgn%2B7oYwbTCbPK1UZ%5CnFoOzqTSRoH1j3pGBhFVC5TtOdqK0VMk%2FI6vzjzYjaZZjFDqlC3bAyy0jWy5Oj7u1%5Cn6BRgsaFet502enTSaAMgx66Xypo2eebLUEP0y%2FS1iKkh3tmQFiyATRipsnfdFXWX%5CnLiVP3MY37kWhv5B9xJPAZ9i6QvS53UAb6d0BZaZ2MvkTUPe%2B0QvVl7vIcI9jlbUj%5CnIVXPWsqtgzkvOEa9a%2FgsEbAz6Ouw00LTX0X01fvffekCgYEA%2BFse8O1gVF%2FlSd%2Bq%5CnwHqi27t65xCYsdbtYDHXQVdJLK1mUSeSIJVaaLN7te3pFfYUg2gv%2BVDJIsR0kk5E%5CnbNTDqI4207%2Bjy9YuwQ7mvwMIsfiBEXoMJrSoWyq40bNfGe%2F6kUmpVe%2FoQTPhUo26%5CnFQxzkuNGRZ1HwsJXjUzL9El%2FXT0CgYEA1IWvAn%2F1ToDoFA1nI%2F4Mm2ppkN4N1H9d%5Cn%2Bk8VQuxNuDcHY0pSeBAoaAGa16Io1qCDDeQFK3WqxDun5DsXO%2Fgea4D1g3CRZW%2B1%5CnBa3J9jqYO%2F63zHlqpG%2BrI2cMYUDoZXZYoD%2FrE%2FAo%2FE3SxeMKgco1Uw1Yf34SHVnr%5Cn0AcwihoCYiMCgYANleZ2ZXXMh8ZiKSMNDmhUPsg1VZoUuF4Z0gAlaeHt2LptHA4J%5CnTEI60f6lcBM9CU4L9ioRqFKoXTjHPBLQJT9ivAzRvnz2TIwYMXl7322dVquwyg1a%5CnHK3M9uRPTFGaeJ8rTW0%2B7zW0Q2NDAc%2B5EQpNcbNJYZYoWDsz1oydm1ulPQKBgQCx%5CnYvwXDBMG%2BZW81wsWAcEoIAQJRS8qBT295jCK8Y5ViqkB%2BVEooeP4HA7QmauYqdV5%5CnzK97%2FPUSYfDbEW9tQMazWKqUkWrqzfi8yrhea74RpaRoaZfXtNWV8TdmHbVcqxGC%5CngJeIxtaO8a5SOhXVC6DCt8r8b5BTK3Em7DlZrCf9HQKBgQCxwq7JOIasHGzYeXBZ%5Cn4nZfZOMEU6hreUTOjEWaQyzqcQ%2F8imnS0Wk8QhZ0Q7ki3JJIdGIJ5ARcogplPX1O%5CnoInK0nrusw69a36D%2FbAFLLbGNKBpa3ypKBsbwlhdu1VkF5%2FXpPcxMAl%2BH%2FkBeILa%5CnT9fOCwGxkFzoBCA03DHlGpALVA%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22backend-api%40prism-ml-194118.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22104654483359467431336%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fbackend-api%2540prism-ml-194118.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  metrics_enabled61 = false
  retry_limit62 = 3
  region63 = "eu-west-1"
  metrics_enabled64 = false
  timeout_ms65 = 5000
  region66 = "eu-west-1"
  retry_limit67 = 3
  # defaults for local runs
  metrics_enabled69 = false

  sqlalchemy_database_uri_a = "postgresql://svc_inventory:7%23DXQVMt%2F34G@events-prod-db.1gzrbpmoezm2.us-east-1.rds.am"
  sqlalchemy_database_uri_b = "azonaws.com:5432/identity?sslmode=verify-full"
  sqlalchemy_database_uri = "${local.sqlalchemy_database_uri_a}${local.sqlalchemy_database_uri_b}"
  region70 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
}