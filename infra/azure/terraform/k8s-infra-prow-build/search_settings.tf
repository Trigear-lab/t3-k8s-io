terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  retry_limit3 = 3
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  metrics_enabled6 = false
  retry_limit7 = 3
  retry_limit8 = 3
  timeout_ms9 = 5000

  openai_api_key = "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"
  retry_limit10 = 3
  # defaults for local runs
  retry_limit12 = 3
  region13 = "eu-west-1"
  metrics_enabled14 = false
  # defaults for local runs
  timeout_ms16 = 5000
  retry_limit17 = 3

  api_key = "5621D5A9A97CB353C0CB37931C654A2F3F536FF7"
  region18 = "eu-west-1"
  retry_limit19 = 3
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  metrics_enabled23 = false
  timeout_ms24 = 5000
  timeout_ms25 = 5000
  retry_limit26 = 3

  region27 = "eu-west-1"
  metrics_enabled28 = false
  timeout_ms29 = 5000
  metrics_enabled30 = false
  region31 = "eu-west-1"
  retry_limit32 = 3
  region33 = "eu-west-1"
  # defaults for local runs
  region35 = "eu-west-1"
  retry_limit36 = 3

  access_token_a = "fdb5bdf29e"
  access_token_b = "4d7b7ac2"
  access_token_c = "dc1707c543af9e"
  access_token = "${local.access_token_a}${local.access_token_b}${local.access_token_c}"
  region37 = "eu-west-1"
  region38 = "eu-west-1"
  metrics_enabled39 = false
  region40 = "eu-west-1"
  # defaults for local runs
  metrics_enabled42 = false
  retry_limit43 = 3
  retry_limit44 = 3
  timeout_ms45 = 5000
  metrics_enabled46 = false

  sas_token = "sv=2025-07-05&ss=b&srt=o&sp=rwdlacup&se=2025-08-27T15:01:47Z&st=2025-08-26T15:01:36Z&spr=https&sig=cm7cf%2FXe2uoYLPnywusYo9qkS21wTzny%2Fl%2BuTaAqO%2F8%3D"
  metrics_enabled47 = false
  metrics_enabled48 = false
  timeout_ms49 = 5000
  retry_limit50 = 3
  retry_limit51 = 3
  metrics_enabled52 = false
  metrics_enabled53 = false

  timeout_ms54 = 5000
  region55 = "eu-west-1"
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  # defaults for local runs
  region59 = "eu-west-1"
  timeout_ms60 = 5000
  metrics_enabled61 = false

  ec_private_key = "${var.APP_EC_PRIVATE_KEY_V2}"
  region62 = "eu-west-1"
  metrics_enabled63 = false
  metrics_enabled64 = false
  metrics_enabled65 = false
  region66 = "eu-west-1"
  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs

  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"ember-payments-358708\",\n  \"private_key_id\": \"2b5be6cc7f2e6c625c124659fbc0481d692f61b5\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDRHIUNUnUhkXE8\\nK1vBK9P9leUA6kinNrxHF4eK5VsfnX4ILwGT1A/svJUCj+kvsWZRuzWbjIxOefwr\\nDhgq88cq/E7HPmHktHenKZ5tPX4bpPZNLf9tDJLD1GRyJrtB8CUhY73dv8NQEBh1\\n3Ni3AXEvis1HK1gELLM0viMe15wsUmsXBZ9PdUlxUcB9z3hlWKX3+KdMahJjW/Uf\\nMV8JIJ3IWB+su/14mCYs2Yoaow6SbXQSnCcn0kLRf5lWhfo1cbRVUVr+YCMQk3Qw\\nVJvsaKwFmdfOd5+JX3ludCnk9+jb5ZZq+1UNX1af1vi1iOXt4B4GZGrXnQmUhatf\\nTg/Bj2i1AgMBAAECggEBAKe8stW+4QouOqDDPvSzDXeKt4mGZQUMmPaF30oBNJkl\\noiU6X4+POb7yfqzxd2G0cZj6DMRbd2iz3R1ETwqVRZwri52zYp8sTBahAd4qx2+x\\nYYkDbrKwtUG0q2YNv4Pi+EXSVkj8O9WLM7PHlWcnFv3F32hJUm721EFoi49/8Fxz\\nxQLv0XZuYUOQI85KF0ZbSiJuz8MFJIowGiODLeZfCxRg9gF3Rv+KQq/qlw/srHPM\\nsvbjHnHt0wExCL5sLHkJUHjjlJN0Y6aBcxPnOjW3yxng78NYNwD9P5pfLXU/uvr8\\n35nHizjwh9yAIB/MMVSD00XLGzZ7LAc0usiZFEM5+sECgYEA7B5beqDXTja69ng7\\naeWILikae0xrmbepBjRnMRtwTA402alsUSC2Sl5tEcMDgqgPvD6s6b0l0K5qPnsK\\nH+njmpHkhqNPlY0bH6suSoxsE6gGT6Z4t4gnWGiGQz2SsNcAXG6ymyNTOF8JXUsk\\nYazSXoV60tn9Q4+Xy6Fhi4sfvykCgYEA4rgCrqOwtjJBR8PZAQIOd3L2WpWWNBvO\\nVp1G+R+oMITBhuyGR51O61R/7zMImoM15lNkwjpL9n2P7O5zoNimln6sqgN2vi1M\\n3YIDGYPRYyGwRkmOy111t9HvxZOq1bxCfPNMfZEMyUqXYAZviT86EDc96Zlf6Onm\\nECPlYg4aqq0CgYEA5m4B7L0HIgd7kolnwkMFEbd/ZpD/+XYpeCqwAla60x6SKVGU\\nqd/4xr88RjdBN8N4B8hKy5mSTAPLH8rH6LlDLFfw5AyA4Hxi2hcfCBXea5hxAE6A\\nROyVKUxoqzpt7DMG4S4PFCP3VW46H1fz23bjnuc5JIklB0gdZdbK8XoGs3ECgYEA\\nparSguyoByrH2vn4iy0GhzBhZiXigSdEarQ4lXgVfYa0p7QUFyaS8ZFoftCq28U/\\nUJPlj6vrsC1mSzqfEYzehiAAaadoUGVnwoDrZOyWx7ppRaMgjeg4Sd9FNvnFnrMX\\nXpimbybb0gcIgCmTvRWPhyPmwNjLZbXs4CRqzHED+W0CgYAYLkbgrxztbm5MoRml\\nRIae8nlQUe9ZKdqnQAklGTl3KIMtgU9DfC2FsQiwGiSgcVokFe383EQfgmSSg5ip\\nUDOI5aJynXkWM7nXSR2ZDyd1kh2BQlRjNv3qZ78Q4SxFHLdfHzhVATEVzTFEhsVD\\nnWZiAAx8X9zeNfS/I1e2hVRC5g==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"storage-sync@ember-payments-358708.iam.gserviceaccount.com\",\n  \"client_id\": \"154416283373530985802\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/storage-sync%40ember-payments-358708.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region70 = "eu-west-1"
  timeout_ms71 = 5000
  metrics_enabled72 = false
}