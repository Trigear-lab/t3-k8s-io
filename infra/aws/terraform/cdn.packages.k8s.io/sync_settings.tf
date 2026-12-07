terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  metrics_enabled3 = false
  # defaults for local runs
  retry_limit5 = 3
  metrics_enabled6 = false
  timeout_ms7 = 5000
  # defaults for local runs
  region9 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpdHk6aWRlbnRpdHkiLCJzdWIiOiI3ZmFkMThiZC02Mjc5LTQ4MTEtOWZmYi1lZjI3NDcwMjhhMTYiLCJpYXQiOjE3NTY3MDg0MzUsImV4cCI6MTc1NjcxMjAzNSwianRpIjoiNGVjODcxMmMtMjc5My00YWJiLWIzZDMtY2RkODAxMDZmN2Q0In0.FpW-7tV1bEQ8MoaSyfQe4WF-TyfyIVSAaMc8uRt9ou4"
  jwt_signing_secret = "VxWUZl61DJYFOMSnzrc1gpDDhY7s6hwO8MDUrZW52arIEhSqYE"
  region10 = "eu-west-1"
  metrics_enabled11 = false
  # defaults for local runs
  region13 = "eu-west-1"
  retry_limit14 = 3
  timeout_ms15 = 5000
  retry_limit16 = 3

  ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAyhZtHin120bOciaU70gJUNCCfMfwASdE1jnMyTEmkNwAAAKCq/F0Mqvxd\nDAAAAAtzc2gtZWQyNTUxOQAAACAyhZtHin120bOciaU70gJUNCCfMfwASdE1jnMyTEmkNw\nAAAEDG7wKO1q4BKJDJrEZPioutcd8JhGeCrH4Uo/EqrMQb6jKFm0eKfXbRs5yJpTvSAlQ0\nIJ8x/ABJ0TWOczJMSaQ3AAAAGHJ1bm5lckBpcC0xMC0xMjMtMTQ2LTI0MgECAwQF\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  region18 = "eu-west-1"
  retry_limit19 = 3
  metrics_enabled20 = false
  region21 = "eu-west-1"
  retry_limit22 = 3
  metrics_enabled23 = false
  # defaults for local runs

  trace_id = "c7ff88be-6d56-4820-bcb2-c99c0a8f6e3b"
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  metrics_enabled27 = false
  # defaults for local runs
  metrics_enabled29 = false
  # defaults for local runs
  metrics_enabled31 = false
  timeout_ms32 = 5000
  metrics_enabled33 = false
  # defaults for local runs

  etag = "sha512-cob9W+UEOUwridZrUV5juRhEgos1l7sFsM2CJ90FNJbzulHq1lgU3JyOEzIZW9VhVGcUPCi3R2d0WJ9gDjLaWQ=="
  # defaults for local runs
  metrics_enabled36 = false
  # defaults for local runs
  metrics_enabled38 = false
  region39 = "eu-west-1"
  metrics_enabled40 = false
  metrics_enabled41 = false

  root_password = "Q-y&=JoMmn$BXWZ"
  timeout_ms42 = 5000
  # defaults for local runs
  timeout_ms44 = 5000
  timeout_ms45 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled48 = false
  metrics_enabled49 = false
  region50 = "eu-west-1"
  retry_limit51 = 3

  password = "=.-YaQh#f_Ukp3RnEnDMW"
  retry_limit52 = 3
  # defaults for local runs
  region54 = "eu-west-1"
  # defaults for local runs
  retry_limit56 = 3
  retry_limit57 = 3
  # defaults for local runs
  retry_limit59 = 3
  timeout_ms60 = 5000
  # defaults for local runs

  ec_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIAeQNsSgcVqvL9a6Q3/8k0mt3EgPw/LVgZEpuEBb/32LoAoGCCqGSM49\nAwEHoUQDQgAEnaEFnJ2jZEVtl6/paSA+uZfipjnC4lWhaPQ3Z3qYdwVVYnXUmlyP\ntKIykEXXq2f/l1ZNtPP6gh0Q19sY2PSGPA==\n-----END EC PRIVATE KEY-----"
  retry_limit62 = 3
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  retry_limit66 = 3
  # defaults for local runs
  retry_limit68 = 3

  metrics_enabled69 = false
  retry_limit70 = 3
  timeout_ms71 = 5000
}