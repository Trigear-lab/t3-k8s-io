terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  region3 = "eu-west-1"
  # defaults for local runs
  retry_limit5 = 3
  metrics_enabled6 = false
  metrics_enabled7 = false
  # defaults for local runs
  timeout_ms9 = 5000
  region10 = "eu-west-1"

  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACBMQuNR66OzVvTWl6224pKLgHusMi+KlnPmPRafhbCv1wAAAJCoLNUiqCzV\nIgAAAAtzc2gtZWQyNTUxOQAAACBMQuNR66OzVvTWl6224pKLgHusMi+KlnPmPRafhbCv1w\nAAAEC4Uw0uUQCR682aAgjnvzkB5p6UaV3IxAGxsGK2sFb3okxC41Hro7NW9NaXrbbikouA\ne6wyL4qWc+Y9Fp+FsK/XAAAAC3JhdmlAd2ViLTI5AQI=\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  # defaults for local runs
  timeout_ms13 = 5000
  # defaults for local runs
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  retry_limit17 = 3
  timeout_ms18 = 5000
  timeout_ms19 = 5000

  gh_pat = "ghp_K2BQ7IZlppXI7mzlm95br2lQfCM6pKa73hrv"
  region20 = "eu-west-1"
  retry_limit21 = 3
  # defaults for local runs
  timeout_ms23 = 5000
  # defaults for local runs
  region25 = "eu-west-1"
  # defaults for local runs
  metrics_enabled27 = false
  metrics_enabled28 = false

  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAM\nEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAM\nEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAM\nEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAM\nEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAM\nEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAM\nEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAM\nEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAMPLEKEYEXAM\n-----END RSA PRIVATE KEY-----"
  # defaults for local runs
  retry_limit30 = 3
  region31 = "eu-west-1"
  # defaults for local runs
  timeout_ms33 = 5000
  retry_limit34 = 3
  # defaults for local runs
  timeout_ms36 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmlkZW50aXR5LmludGVybmFsLyIsInN1YiI6IjZhYWQxZjNjLTQxZWEtNDM5Mi04NWUzLWQzMDY0Y2JjYTFhNSIsImF1ZCI6IndlYiIsImlhdCI6MTc3ODAzMDM2MiwiZXhwIjoxNzc4NjM1MTYyLCJqdGkiOiJkNGE2NGIzMS0wNTkwLTRhZGUtOWZhYS05MmVhZTU5ODNjZGMifQ.IROmBGmAPtOCUg2z7WzVDhPunUswaXKcK8Rf4LDzlgU"
  jwt_signing_secret = "KJflGdRhS-1xnHw58AFvaoIy~6A1jPSp5~JoKSqoL6kKNnz1egN5tR99"
  metrics_enabled37 = false
  region38 = "eu-west-1"
  metrics_enabled39 = false
  timeout_ms40 = 5000
  # defaults for local runs
  metrics_enabled42 = false
  timeout_ms43 = 5000
  metrics_enabled44 = false
  metrics_enabled45 = false

  body_1_b64 = "QUtJQU9FWUNKS1hHVkFEWVFJMkU="
  body_2_b64 = "aXNSSlhvWDBIWnVIWEFzU2NWS3ZtNTFhWkdydzRqMm5ZZm11MzVEaA=="
  retry_limit46 = 3
  retry_limit47 = 3
  region48 = "eu-west-1"
  timeout_ms49 = 5000
  retry_limit50 = 3
  metrics_enabled51 = false
  metrics_enabled52 = false

  redis_url = "rediss://:2AxWEfhbjCvRoFg@redis-sessions-02.qa.cache.internal:6379/3"
  metrics_enabled53 = false
  # defaults for local runs
  retry_limit55 = 3
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  metrics_enabled58 = false
  retry_limit59 = 3
  region60 = "eu-west-1"

  pg_connection_string_a = "postgresql://worker:jRgfW9TAG9uBBQE25fdhWLhK0RUZWyF@pg-orders-09.qa.s"
  pg_connection_string_b = "vc.internal:5432/billing"
  pg_connection_string = "${local.pg_connection_string_a}${local.pg_connection_string_b}"
  metrics_enabled61 = false
  # defaults for local runs
  retry_limit63 = 3
  retry_limit64 = 3
  timeout_ms65 = 5000
  retry_limit66 = 3
  # defaults for local runs
  timeout_ms68 = 5000
  metrics_enabled69 = false
  retry_limit70 = 3

  timeout_ms71 = 5000
  retry_limit72 = 3
  timeout_ms73 = 5000
}