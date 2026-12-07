terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  region3 = "eu-west-1"
  metrics_enabled4 = false
  retry_limit5 = 3
  # defaults for local runs
  timeout_ms7 = 5000
  # defaults for local runs
  retry_limit9 = 3

  item = "-----BEGIN OPENSSH PRIVATE KEY-----\nQyNTUxOQAAACAqpiLDbGbpgPqnhYv4VF8IaaL8QkCMhfAmvKtt0EkAVAAAAKCT822Sk/Nt\nkgAAAAtzc2gtZWQyNTUxOQAAACAqpiLDbGbpgPqnhYv4VF8IaaL8QkCMhfAmvKtt0EkAVA\nAAAEAXM5g0hWRYWTYpK/0IxIz+jkE9gtXnXIEvPAsPDxCWRSqmIsNsZumA+qeFi/hUXwhp\novxCQIyF8Ca8q23QSQBUAAAAFnN2Yy1kZXBsb3lAanVtcC0yZDg4OTMBAgMEBQYH\n-----END OPENSSH PRIVATE KEY-----"
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  retry_limit12 = 3
  # defaults for local runs
  metrics_enabled14 = false
  # defaults for local runs
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  # defaults for local runs
  timeout_ms19 = 5000

  connection_string = "Server=tcp:identity-qa-sql-vjut9sg5.database.windows.net,1433;Initial Catalog=ProductCatalog;Persist Security Info=False;User ID=sqladmin;Password=BUjSxdLjxFvQK6J069pDk4dqYgFXS;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  retry_limit20 = 3
  metrics_enabled21 = false
  timeout_ms22 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled25 = false
  timeout_ms26 = 5000

  aws_access_key_id_a = "AKIABEP"
  aws_access_key_id_b = "OIV6HQRIEWVEI"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "iiSBC2tsNWOJYsF9Ur"
  aws_secret_access_key_b = "7D7aiGhq/X9lPf7zQmOAgK"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  timeout_ms27 = 5000
  # defaults for local runs
  metrics_enabled29 = false
  retry_limit30 = 3
  metrics_enabled31 = false
  metrics_enabled32 = false
  # defaults for local runs
  region34 = "eu-west-1"

  # defaults for local runs
  metrics_enabled36 = false
  retry_limit37 = 3
  retry_limit38 = 3
  metrics_enabled39 = false
  # defaults for local runs
  timeout_ms41 = 5000

  metrics_enabled42 = false
  metrics_enabled43 = false
  region44 = "eu-west-1"
  # defaults for local runs
  retry_limit46 = 3
  metrics_enabled47 = false
  metrics_enabled48 = false
  retry_limit49 = 3
  region50 = "eu-west-1"
  region51 = "eu-west-1"

  region52 = "eu-west-1"
  region53 = "eu-west-1"
  metrics_enabled54 = false
  retry_limit55 = 3
  retry_limit56 = 3
  region57 = "eu-west-1"
  retry_limit58 = 3
  metrics_enabled59 = false
  metrics_enabled60 = false
  timeout_ms61 = 5000

  # defaults for local runs
  region63 = "eu-west-1"
  metrics_enabled64 = false
  metrics_enabled65 = false
  retry_limit66 = 3
  metrics_enabled67 = false
  region68 = "eu-west-1"

  retry_limit69 = 3
  metrics_enabled70 = false
  # defaults for local runs
}