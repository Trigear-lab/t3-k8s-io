terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  retry_limit3 = 3
  metrics_enabled4 = false
  region5 = "eu-west-1"
  retry_limit6 = 3
  region7 = "eu-west-1"
  # defaults for local runs
  metrics_enabled9 = false
  retry_limit10 = 3

  id_ed25519 = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACBmAksc22nLDFA8nqxMGB/ZSuXzAiiev8/t6/tmtVjFnwAAAJDRW/cv0Vv3\nLwAAAAtzc2gtZWQyNTUxOQAAACBmAksc22nLDFA8nqxMGB/ZSuXzAiiev8/t6/tmtVjFnw\nAAAEAD4d+hroq4AD2oeyK31BHloh0wXlCsIYRZ4fF3s2x9FWYCSxzbacsMUDyerEwYH9lK\n5fMCKJ6/z+3r+2a1WMWfAAAADWFsZXhAYnVpbGQtMjc=\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  # defaults for local runs
  region15 = "eu-west-1"
  # defaults for local runs
  region17 = "eu-west-1"

  maps_api_key_a = "AIza2Eqbht5pGXmLkHxud"
  maps_api_key_b = "HdD82yu6hr293XZL1V"
  maps_api_key = "${local.maps_api_key_a}${local.maps_api_key_b}"
  # defaults for local runs
  # defaults for local runs
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  retry_limit24 = 3
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmNvcmUuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoiMTU4NDEwNDQiLCJhdWQiOiJtb2JpbGUtYXBwIiwiaWF0IjoxNjg5MTMwMTgzLCJleHAiOjE2ODkyMTY1ODN9.Rw6cMGsA556R802WT9SnKbcMpbf-WZdYDkhkyuuHihE"
  jwt_signing_secret = "nAedt@AEMkCTeAVQzS5qupHCv&s3K8vj"
  region26 = "eu-west-1"
  # defaults for local runs
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  retry_limit31 = 3
  metrics_enabled32 = false
  metrics_enabled33 = false

  signing_key = "REPLACE_WITH_STAGING_PRIVATE_KEY_PEM"
  timeout_ms34 = 5000
  metrics_enabled35 = false
  retry_limit36 = 3
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  metrics_enabled39 = false
  # defaults for local runs
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  # defaults for local runs

  metrics_enabled44 = false
  metrics_enabled45 = false
  # defaults for local runs
  metrics_enabled47 = false
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  retry_limit53 = 3

  database_url = "mysql://catalog_rw:RDjERg.vLrZP%21%2F7%2CprTrR@mysql-events-02.prod.svc.internal:3306/payments?ssl-mode=VERIFY_IDENTITY"
  retry_limit54 = 3
  timeout_ms55 = 5000
  metrics_enabled56 = false
  # defaults for local runs
  metrics_enabled58 = false
  metrics_enabled59 = false
  retry_limit60 = 3

  text = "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"
  region61 = "eu-west-1"
  retry_limit62 = 3
  metrics_enabled63 = false
  retry_limit64 = 3
  retry_limit65 = 3
  metrics_enabled66 = false
  # defaults for local runs
  metrics_enabled68 = false

  line_1 = "AKIABESODLXVGMVYYNYD"
  line_2 = "3uSLLPfkOMzG8ykdx4AuS3mKYMnBEmUrAr3gpnwZ"
  retry_limit69 = 3
  # defaults for local runs
  metrics_enabled71 = false
}