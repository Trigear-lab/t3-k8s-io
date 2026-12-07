terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  retry_limit6 = 3
  region7 = "eu-west-1"

  v_a = "mysql://api_user:789dOQYn"
  v_b = "SQaEO35p@catalog-dev-mysql.1opoziglrw7z.us-west-2.rds.amazonaws.com:3306/billing"
  v_c = "?ssl-mode=VERIFY_CA"
  v = "${local.v_a}${local.v_b}${local.v_c}"
  timeout_ms8 = 5000
  # defaults for local runs
  metrics_enabled10 = false
  metrics_enabled11 = false
  retry_limit12 = 3
  region13 = "eu-west-1"
  region14 = "eu-west-1"

  attr_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNDbzBROURQZDNGdHU1UUJPNTJXVnJkaG5wY05JZTFYc25JcjlPdG9rR2lyd0FBQUtEYTRHcnoydUJxCjh3QUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDQ28wUTlEUGQzRnR1NVFCTzUyV1ZyZGhucGNOSWUxWHNuSXI5T3Rva0dpcncKQUFBRUNkS3JVUlZnT0hpUmVDcWptL3l5R0NMb1UrNkVvdmNpSDRPK1gvN2dSemE2alJEME05M2NXMjdsQUU3blpaV3QyRwplbHcwaDdWZXljaXYwNjJpUWFLdkFBQUFHR0Z1YzJsaWJHVkFhWEF0TVRBdE1qVTFMVGMxTFRFd09RRUNBd1FGCi0tLS0tRU5EIE9QRU5TU0ggUFJJVkFURSBLRVktLS0tLQ=="
  # defaults for local runs
  metrics_enabled16 = false
  # defaults for local runs
  region18 = "eu-west-1"
  metrics_enabled19 = false
  retry_limit20 = 3
  # defaults for local runs

  retry_limit22 = 3
  retry_limit23 = 3
  # defaults for local runs
  timeout_ms25 = 5000
  region26 = "eu-west-1"
  retry_limit27 = 3
  timeout_ms28 = 5000
  timeout_ms29 = 5000

  checksum = "ca1e4326cbb053156fb18718e519d7f1e2a10bc1ddf111f7e90ef3f25d50d6a0"
  # defaults for local runs
  # defaults for local runs
  region32 = "eu-west-1"
  retry_limit33 = 3
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  retry_limit36 = 3
  region37 = "eu-west-1"
  retry_limit38 = 3

  github_token = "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"
  metrics_enabled39 = false
  retry_limit40 = 3
  metrics_enabled41 = false
  retry_limit42 = 3
  retry_limit43 = 3
  # defaults for local runs
  metrics_enabled45 = false

  param_b64 = "NmZjOGU4YjdlM2MwMDcwOTdjZjdjODllYTQxYjg1ODY="
  retry_limit46 = 3
  retry_limit47 = 3
  metrics_enabled48 = false
  # defaults for local runs
  # defaults for local runs
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  metrics_enabled53 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguaWRlbnRpdHkuaW50ZXJuYWwiLCJzdWIiOiJ1c3JfZlQ3Wmo0Z2VjUkNEQzRNYyIsImF1ZCI6Im9yZGVycy1hcGkiLCJpYXQiOjE3ODA4NTQ1MjgsImV4cCI6MTc4MDg1NTQyOCwic2NvcGUiOiJvcmRlcnM6d3JpdGUifQ.ATKdlvVXDGnyrBUd7n03oo4D2rOmSJMv_3xQXCR2DL0"
  jwt_signing_secret = "js%3Dx6GWZxRT%23Bzy~c%3Dt9hoc%2B5x8%3DRE39ygeDX2dquJAK2PGJ%26G.%26T"
  metrics_enabled54 = false
  retry_limit55 = 3
  # defaults for local runs
  retry_limit57 = 3
  timeout_ms58 = 5000
  timeout_ms59 = 5000
  retry_limit60 = 3

  # defaults for local runs
  region62 = "eu-west-1"
  region63 = "eu-west-1"
}