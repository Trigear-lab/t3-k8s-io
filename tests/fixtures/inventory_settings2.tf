terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  metrics_enabled6 = false
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  region9 = "eu-west-1"
  metrics_enabled10 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6Ijk2MzY2OTY3IiwiYXVkIjoiZ3JhcGhxbC1nYXRld2F5IiwiaWF0IjoxNzM2MTg0OTA0LCJleHAiOjE3MzYxODU4MDR9._yVx-nXH4ZJzjkgkdxDe1VQd-PaUVlFdYKUzYu-J9rs"
  jwt_signing_secret = "X9hCdT881&H*coXqH48W+9E7V.dE_3&T4Bxh.7SfnFSLa6O~y912V"
  metrics_enabled11 = false
  timeout_ms12 = 5000
  retry_limit13 = 3
  retry_limit14 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled17 = false
  timeout_ms18 = 5000
  timeout_ms19 = 5000

  azure_sql_connectionstring = "Server%3Dtcp%3Abilling-dev-sql-lotu.database.windows.net%2C1433%3BInitial%20Catalog%3DCustomers%3BPersist%20Security%20Info%3DFalse%3BUser%20ID%3Dsvc_billing%3BPassword%3D4zpuzWdUuhxYO6leLv4TVw33YJe%3BMultipleActiveResultSets%3DFalse%3BEncrypt%3DTrue%3BTrustServerCertificate%3DFalse%3BConnection%20Timeout%3D30%3B"
  timeout_ms20 = 5000
  retry_limit21 = 3
  timeout_ms22 = 5000
  # defaults for local runs
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  region27 = "eu-west-1"
  region28 = "eu-west-1"

  primary_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJpZGVudGl0eS1hdXRoIiwic3ViIjoiMTgxMTk3NGYtNDQ1NS00Y2ZjLWFjNDctY2IyNTAzMDQxYzlkIiwiYXVkIjoiZ3JhcGhxbC1nYXRld2F5IiwiaWF0IjoxNjgzMTYxNzI1LCJleHAiOjE2ODMxNjIwMjV9.nsDXtuhE0OcEUfP36s6QkeCWlpXVxvOdrv49_9ZPRT8"
  us_jwt_signing_secret = "nZ4bzp.g57I~.dr2KK+fxmk^HFQ~xL=DTrVH9KgRPC-KM@pe"
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  # defaults for local runs
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  region35 = "eu-west-1"

  us_jwt_token_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgub3JkZXJzLmludGVybmFsIiwic3ViIjoidXNyX2g5NVlrT0xjWFR"
  us_jwt_token_b = "OanRWM0wiLCJpYXQiOjE3MjA4NDY2MDEsImV4cCI6MTcyMDg1MDIwMSwianRpI"
  us_jwt_token_c = "joiMzU1OGQxNzEtOGM2MS00ZWU4LTgyYmMtNTNmOWFkZmYwNzk5In0.A_MV5Tip6SECOTyN8cYWwN5MMrneRPiy4r_7V0sRtZU"
  us_jwt_token = "${local.us_jwt_token_a}${local.us_jwt_token_b}${local.us_jwt_token_c}"
  eu_jwt_signing_secret_a = "AUhpDyD_3=1d"
  eu_jwt_signing_secret_b = "71yP70QtBi06p@!rheaIxso"
  eu_jwt_signing_secret = "${local.eu_jwt_signing_secret_a}${local.eu_jwt_signing_secret_b}"
  # defaults for local runs
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  metrics_enabled39 = false
  metrics_enabled40 = false
  region41 = "eu-west-1"
  timeout_ms42 = 5000
  retry_limit43 = 3

  region44 = "eu-west-1"
  timeout_ms45 = 5000
  region46 = "eu-west-1"
  metrics_enabled47 = false
  metrics_enabled48 = false
  timeout_ms49 = 5000
  # defaults for local runs

  azure_storage_key_a = "c31mXvLLUxksZLTVdxHLaEyMSA/dXLCr95ZxJuLntp2qc"
  azure_storage_key_b = "tiwBjpj65u5pyB0tYLD4HIsh8hyLv9u7h5kVeOVNQ=="
  azure_storage_key = "${local.azure_storage_key_a}${local.azure_storage_key_b}"
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  retry_limit53 = 3
  # defaults for local runs
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  # defaults for local runs
  retry_limit58 = 3
  # defaults for local runs

  retry_limit60 = 3
  retry_limit61 = 3
  metrics_enabled62 = false
  timeout_ms63 = 5000
  retry_limit64 = 3
  # defaults for local runs
  timeout_ms66 = 5000
  timeout_ms67 = 5000

  internal_azure_storage_key_a = "YYrizoIk1hZz"
  internal_azure_storage_key_b = "hoVTEb1k18zGWlTB7ZwwG2vAB6jObZhZROURt7+c/NM"
  internal_azure_storage_key_c = "qdgoqxonBxCAA0JY5HMI/QIoli3IHOw=="
  internal_azure_storage_key = "${local.internal_azure_storage_key_a}${local.internal_azure_storage_key_b}${local.internal_azure_storage_key_c}"
  timeout_ms68 = 5000
  region69 = "eu-west-1"
  region70 = "eu-west-1"
}