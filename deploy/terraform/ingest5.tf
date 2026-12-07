terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  timeout_ms3 = 5000
  # defaults for local runs
  region5 = "eu-west-1"
  # defaults for local runs
  region7 = "eu-west-1"
  timeout_ms8 = 5000
  # defaults for local runs
  # defaults for local runs

  retry_limit11 = 3
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs
  # defaults for local runs
  region16 = "eu-west-1"
  # defaults for local runs
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  metrics_enabled20 = false

  entry = "Server=tcp:orders-qa-sql-1jy2.database.windows.net,1433;Initial Catalog=AppDb;Persist Security Info=False;User ID=etl_loader;Password=aGerbkpHpP8TsYZ;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  metrics_enabled21 = false
  metrics_enabled22 = false
  timeout_ms23 = 5000
  retry_limit24 = 3
  retry_limit25 = 3
  retry_limit26 = 3
  timeout_ms27 = 5000

  region28 = "eu-west-1"
  metrics_enabled29 = false
  timeout_ms30 = 5000
  retry_limit31 = 3
  retry_limit32 = 3
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  metrics_enabled35 = false
  region36 = "eu-west-1"

  line_a = "AIzaaF_wrUx9C-T7uYpVGs_7Jl2N0"
  line_b = "Skvu"
  line_c = "fGS1Vt"
  line = "${local.line_a}${local.line_b}${local.line_c}"
  retry_limit37 = 3
  metrics_enabled38 = false
  metrics_enabled39 = false
  retry_limit40 = 3
  # defaults for local runs
  timeout_ms42 = 5000
  retry_limit43 = 3
  retry_limit44 = 3
  # defaults for local runs
  timeout_ms46 = 5000

  timeout_ms47 = 5000
  region48 = "eu-west-1"
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  # defaults for local runs

  huggingface_token = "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"
  metrics_enabled57 = false
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  retry_limit60 = 3
  # defaults for local runs
  metrics_enabled62 = false
  # defaults for local runs
  retry_limit64 = 3

  svc_ref_a = "LFvX8rrhLPT9KdRoGSe378"
  svc_ref_b = "cuqDqj4hRIjHBGy"
  svc_ref = "${local.svc_ref_a}${local.svc_ref_b}"
  metrics_enabled65 = false
  # defaults for local runs
  region67 = "eu-west-1"
  timeout_ms68 = 5000
  timeout_ms69 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZjR3hoZEdadmNtMDZhV1JsYm5ScGRIa2lMQ0p6ZFdJaU9pSTJORFUwTkRNMElpd2lhV0YwSWpveE56SXhPVGd3TURJeUxDSmxlSEFpT2pFM01qSXdNRGc0TWpKOS44TGRTakpyOTZRNEVqcDJQVENBU05saWtOdWZjQkl2WGU2LTY4T3hlS0c4"
  jwt_signing_secret_b64 = "NGdTRXMuMTB3UEtAJCYhWiN2T00xSXdHJCE1Jk9PWXdAYVMkemUjdERGYyVqU2RHJDJuQndnNkU="
  timeout_ms73 = 5000
  # defaults for local runs
  retry_limit75 = 3
}