terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  timeout_ms3 = 5000
  retry_limit4 = 3
  metrics_enabled5 = false
  metrics_enabled6 = false
  retry_limit7 = 3
  # defaults for local runs
  region9 = "eu-west-1"

  git_ssh_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1"
  git_ssh_key_b = "rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDHuC03HeSCcDnxWhOVVd5p3x2JLFXtfOlimZ+Qruk+tQAAAJj46ABE+OgA\nRAAAAAtzc2gtZWQyNTUxOQAAACDHuC03HeSCcDnxWhOVVd5p3x2JLFXtfOlimZ+Qruk+tQ\nAAAEAKH0EkXBIaqRURSeZGtgK+u/Ht6qNApcs3q7JsxTRN/se4LTcd5IJwOfFaE5VV3mnf\nHYksVe186WKZn5Cu6T61AAAAEmFwcEBpcC0xMC01NS03Mi0zMwECAw==\n-----END OPENSSH PRIVATE KEY-----"
  git_ssh_key = "${local.git_ssh_key_a}${local.git_ssh_key_b}"
  metrics_enabled10 = false
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  # defaults for local runs
  region15 = "eu-west-1"
  metrics_enabled16 = false
  retry_limit17 = 3
  metrics_enabled18 = false

  azure_storage_connection_string_a = "DefaultEndpointsProtocol=https;Account"
  azure_storage_connection_string_b = "Name=stquartzdiagdev7716;AccountKey=iXQeZtXbsAMjgR92+Jho1x/R7G2df7F5y5A2zFAesMqxtkVQrm3/zLUXEfBtjq6lyCQQ4Ox1r3H0eFrVpjCyQw==;EndpointSuffix=core.windows.net"
  azure_storage_connection_string = "${local.azure_storage_connection_string_a}${local.azure_storage_connection_string_b}"
  timeout_ms19 = 5000
  # defaults for local runs
  metrics_enabled21 = false
  metrics_enabled22 = false
  retry_limit23 = 3
  retry_limit24 = 3
  region25 = "eu-west-1"
  timeout_ms26 = 5000

  region27 = "eu-west-1"
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  metrics_enabled30 = false
  retry_limit31 = 3
  retry_limit32 = 3
  # defaults for local runs
  timeout_ms34 = 5000
  # defaults for local runs
  metrics_enabled36 = false

  # defaults for local runs
  retry_limit38 = 3
  # defaults for local runs
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  metrics_enabled42 = false
  retry_limit43 = 3

  aws_access_key_id = "AKIAKHIO2O2J2HGJFVZ7"
  aws_secret_access_key = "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"
  metrics_enabled44 = false
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  retry_limit47 = 3
  timeout_ms48 = 5000
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  retry_limit51 = 3
  metrics_enabled52 = false
  region53 = "eu-west-1"

  apns_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIJqIAz1FeIxNypm52AJ9tZsFwaHgcpingNBwfy7ZnWZKoAoGCCqGSM49\nAwEHoUQDQgAEAIdOrg0awspXO6D8uhutedzSxplQCEgxEFfKn5F36uX2ZgnHA7oR\niSA18mIeyJIV4ZxHwQ9Gv9ZphivShNWdeQ==\n-----END EC PRIVATE KEY-----"
  # defaults for local runs
  retry_limit55 = 3
  metrics_enabled56 = false
  region57 = "eu-west-1"
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  retry_limit61 = 3
  timeout_ms62 = 5000
  metrics_enabled63 = false

  gh_pat = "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"
  metrics_enabled64 = false
  retry_limit65 = 3
  # defaults for local runs
  timeout_ms67 = 5000
  metrics_enabled68 = false
  timeout_ms69 = 5000
  region70 = "eu-west-1"
  region71 = "eu-west-1"
  timeout_ms72 = 5000
  # defaults for local runs

  body_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmlkZW50aXR5LmludGVybmFsLyIsInN1YiI6ImVjNzJjZDRjLTk1ZDctNGFmMy05ZDM2LTc1NTUwZDk5YWIyNiIsImF1ZCI6ImFwaSIsImlhdCI6MTc3MjgzMDEwOCwiZXhwIjoxNzcyODMwNDA4fQ.VG6p5_aqT2nVH482VNQQFYitkb_B-K9EAn2h0OlyWBQ"
  body_2 = "CFfmn7rw73%40%210o%3Dwewfz_%2AG8As8bEOT0~d%236moa.JUVNZU9%234U6WuZbHlC0FdPN"
  # defaults for local runs
  metrics_enabled75 = false
  # defaults for local runs
}