terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  timeout_ms2 = 5000
  metrics_enabled3 = false
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  metrics_enabled6 = false
  timeout_ms7 = 5000
  timeout_ms8 = 5000

  aws_access_key_id_a = "AKIAHMPNG7G6V"
  aws_access_key_id_b = "U4B3FYS"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "wu7yQoNZDxRxCkKZ1VY"
  aws_secret_access_key_b = "HwuQ6BVgOWwvQY0ph0t5x"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  region9 = "eu-west-1"
  retry_limit10 = 3
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  retry_limit15 = 3

  entry_a = "https://hooks.slack.com/services/"
  entry_b = "TETGCULV6/B7NHB9Z3LEU/nxMsphxCIzPYB6fgyTg3"
  entry_c = "fWQE"
  entry = "${local.entry_a}${local.entry_b}${local.entry_c}"
  region16 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled19 = false
  # defaults for local runs
  metrics_enabled21 = false
  retry_limit22 = 3

  storage_connection_string = "DefaultEndpointsProtocol%3Dhttps%3BAccountName%3Dmapleetltest6n1b%3BAccountKey%3DbyO57ymL89OswfrmH96pyn2x%2B%2FsRQI%2Bhu9H1%2FHB%2FoxYWTnsAbHeAOF3ak0JmFSLk6HaOr3ainKcSLhooy1wzjw%3D%3D%3BEndpointSuffix%3Dcore.windows.net"
  region23 = "eu-west-1"
  # defaults for local runs
  metrics_enabled25 = false
  # defaults for local runs
  retry_limit27 = 3
  timeout_ms28 = 5000
  metrics_enabled29 = false

  mail_pass = "6HndLPc%26-PxsVh4Qq.HK%21IE"
  # defaults for local runs
  # defaults for local runs
  retry_limit32 = 3
  region33 = "eu-west-1"
  # defaults for local runs
  region35 = "eu-west-1"
  retry_limit36 = 3
  # defaults for local runs
  timeout_ms38 = 5000

  db_password = "nf.RtFRJIjBgV84vXg_u%26U4"
  retry_limit39 = 3
  region40 = "eu-west-1"
  metrics_enabled41 = false
  retry_limit42 = 3
  retry_limit43 = 3
  metrics_enabled44 = false
  metrics_enabled45 = false
  retry_limit46 = 3
  metrics_enabled47 = false
  retry_limit48 = 3

  cfg_a = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"my-example-project-5562\",\n  \"private_key_id\": \"0123456789abcdef0123456789abcdef01234567\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDTtf8Thp6+L16g\\n/x5qQcYpwUqJKFeoXcNPzB3xiaeyDYPk994S54OmxAC4g7Qvc09BhE8Ig2DPmGtx\\nFEiaviVHm/swlFE/zzFNbP6Ub7jxYKX7ubzyR8SLriQITXW04WZNC6AE8YwgWRfj\\n7DI/dBx6FnIJ8b5UVYFCgFQxwkJECj44j/6Ph2RtoAjdH+WygIFBdyzZYk80KuIX\\nYgXM8cpICyI+5sV/xmvNWmbBTiqOu3Kbc8W6ef8JJg1lBzMGyDgAiU5jUnbuc/0m\\niFzJvuQc0JnZXWuZonEjNXpDmhqvr7NJfaOxgJUulsBSs3MMHl39AV+VNDw7+MMP\\na+qi9AdBAgMBAAECggEACV8UBHRAEKEeKjhAy2lP8Uc6GmorvysvWxfo92klgC8y\\n+G60aNfQrxAcDA7gaf1Ls9W8fd766RWRI/dG43qpQcs4ykS2eAGe6BN8DWwInr6t\\nekAVig/9NkWmGKv9Gt2jXqO2GKHslv36nb811jM4k3rs313RFACY8S2nDHDR6BsL\\nT+8/Pd40lfP8rY6joMiBLLpZo+7YhKKW0w96ioqO7+PFMSWWVE+XF6BAfCSMGs2P\\nUOXxeioYXHyWHLkgQX1IubljOT7vUQdPkY495OiEC7Fn/jUNxem5CTCgQf1tGrx9\\nq2lsbHhc2hMfhHrkyO6lIAV86STVtBGpCnqYiAvv8QKBgQD46ZQQGzemEGLE27Tv\\nIctCxscPJLJoezhDDrzMqDD5qXqmqKZ/r7OCxZV7zzyLVFOnnF+ToWWMGT/ltGUQ\\nJq0TkqTpkUJaUCm6tpjA8oDJomy150/3bzuqbT3CsnB3kUgu8tTLkXFZKkLSx8Ua\\ntEpTHvdJP6i6FPsX64JOvc4ojQKBgQDZvT3V0t8Dn3YKPrhtIT4HN5M6LyD9+hA7\\nK72Gnw11Pu6iKFEV543jikD7Jd22OrMk4Mmu9KwYsu0S1jRy8q2cWqUJyJtQPsDP\\nBiV8rUoydmEYIfc3uG7PoZzffOTiurkFGOEoynr0JYKlTgFh+il1f0xG/WkElmmr\\n1X6Q+/ZOhQKBgQCcBwbqBbWfYhwXnEVRtNRN+n5jDrTK65p75mwQuclhZoxcldEw\\nrvmOmr42StR/3g9GPK5owz39UQKNwcOsGSJa54x6YLTAGgneYYFlSV3Thv4wFFw7\\nFT3IegvB1MrNGIOv8kXTiUsNAoG60MDMGYGRkxKdlsr0QhyXhOg85ZuqLQKBgB0W\\nZdNRx08hl1BJDrQtc67dIsLsFtk29cIh1sDMMK0QCisJfcOSWmciSgoDBfpZHyN3\\nEBpaPz9Rb9BLY1hTyRORHGkRLoZqy7EcXheowre5DsF9kBwWfF8qdN16Ps13Kk5f\\nA31Ch2hkNm7E2/RtyeoTZmo5YjUlrtowvCa8MixNAoGBAPNk8Fvsdh1wARdOcb6r\\nAKIX1bHKwnVdzPGLeP4VevG4O8wHdFKCX8FSX8UFMC1urZ4nB8u0zNQ/o5kbWaUz\\nOfwZjbJ9oWx0QIhramc8q6CdKh22dLx2mHXQN7i6aYx9kHUNWlLfzjlonFliaLmV\\nn2gGIGSPf7OcBiu8u+0asQfn\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"example-sa@my-example-project-5562.iam.gserviceaccount.com\",\n  \"client_id\": \"123456789012345678901\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/example-sa%40my-example-project-5562.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  metrics_enabled52 = false
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  retry_limit55 = 3
  # defaults for local runs
  timeout_ms57 = 5000
  timeout_ms58 = 5000

  metrics_enabled59 = false
  metrics_enabled60 = false
  # defaults for local runs
  metrics_enabled62 = false
  region63 = "eu-west-1"
  retry_limit64 = 3
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  retry_limit67 = 3
  region68 = "eu-west-1"

  timeout_ms69 = 5000
  region70 = "eu-west-1"
  retry_limit71 = 3
}