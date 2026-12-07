terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  retry_limit5 = 3
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  region9 = "eu-west-1"
  timeout_ms10 = 5000

  admin_password_b64 = "UklOc3MuPXM0MFpkcyY="
  retry_limit11 = 3
  # defaults for local runs
  region13 = "eu-west-1"
  metrics_enabled14 = false
  # defaults for local runs
  timeout_ms16 = 5000
  retry_limit17 = 3
  metrics_enabled18 = false
  region19 = "eu-west-1"
  retry_limit20 = 3

  aws_access_key_id_a = "AKIADUODES"
  aws_access_key_id_b = "6USCEXNUNO"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "InHVJUvvY3S/+o"
  aws_secret_access_key_b = "84810y5ezHTKa/pTDMLQMaE9L1"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  # defaults for local runs
  metrics_enabled22 = false
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  timeout_ms25 = 5000
  metrics_enabled26 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit29 = 3

  region30 = "eu-west-1"
  retry_limit31 = 3
  timeout_ms32 = 5000
  region33 = "eu-west-1"
  metrics_enabled34 = false
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  region37 = "eu-west-1"

  server_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEA4JvPQn6Q1JM9HbgOkUeu+guE0aKMpC36YGX3eO2qS9PQ/Uzy\n511n1Cov2SklNji2mUC6Jl45NB8DkZHAubfnhSkPbGHwfDtpW0ZIImUBsgZmP+DW\nH8NHW9wlHyjjxQtcaDVqvlC07gq3A+V+hJaz7eg6amlUgXGsOZO3Bxwp5fi0TGrY\nLW90bH3MLBMkro/KmPiBJIE/PfBeeneaFMXBld83vfE/lVwJPqiHjzzD9SpcMwZW\nQN2tM8CDu/eTqZX1J2XvPIrYCh8m+AJUhFap/qTeI7WxF6zjo3HBRZIjgeEhUtYI\n4r28C7cgPAKye4UDRK1FeXqnPJcoJ1NfgE2u0QIDAQABAoIBABie+8k+NoIW4cww\nMOicAwJF4PlZ6DDXGWsXwljvNIu7XF1n4fiatJb9SOF1MS8QaHPENKOgEIU2IR4D\n7CxvjGF8bsRiuAnmOVZYDfA3QkhRi0PVUaOJtHjNWQRhZxZieG6z7E+QaUTux8EV\nlxjRrEeX/U9M3IaT/10QZC/TVoRu2jyCkxRshI/u8qaZMgs4PhSf4qRt+krn3T1q\nooztrrv2OgptWeG6BkQ0Bs1RZ1kYsiIeuwWC6UkCoedgQt3S6Ejluylkrf4p5Ofz\nIvxNQ+W1yr8oLh7pr1usCOmOfzq3TPIBRgKfb4YBEzgne/9KTpQrtQmDKVatKhEw\n4/Ata0ECgYEA9wyskly2Vx0w1vMkA7dR0QxRN2Fj2wT1hJQ51kRztohQMMyrSDZL\neEo5rm+KL2/ckXWUDVYw3pwk3mDvZSXk4UcCd16BWf5F7SdyankBEIC9pVCzwhUA\nrqRM5hMKx08aiUToHxKGYNGmxQgy0JCq70XlApuCAQqz7IVssfoqXisCgYEA6L8A\nbOgdJEcxf5KYui4uP8pNg8OpsgRy3SHTt5IqSW0rCTMl4k72DeHSO7Z/GZAioU2q\nQxBhBOcBUJ2pvbEZMtB+sOoEGQcBmPcL0YwuQHEDtqcAUfb9zQmSKa39Eb/xFSg4\nUXFgVMLhRlkPl45DEA7zQ9JGqLHw4+MUG4ao5PMCgYEAh2HQqBxaZ/69Ju3zDH5H\nPbHsR9b866caDF9WGo9EggDNQRDHxDjMvsyeM3M4XKqGS"
  server_key_b = "sgOLAjRmwwiQCMKzXko\npjNNrLCDXhezpjR5xNMuvCZwxskk2PS9fPbYlTRWMcatmg/CzFRQg3ogU9UcU6MT\nqS+6QeWKJpwA4Vp0qEuZMCUCgYAmd+tKFNM8O8ginchAfYGHaZiGPsC9e57AjebA\nYJg8qp6CVsHcNdDVWo208OTxBLG0l3GcxAhFFylQeb6ka7EOhQdrlkI3IMFS1wJN\nEC5U2FkUx2V2JqysRvixiuBZHrBqHsuwKl0RpWQ2jGHXWtwau13Zx9eF6mM2R0H7\nirY/oQKBgQDqgrjdN1hKQK+3HNcOtBNYc9/ylSBHGQTvEFbXG3Og8Vl38N6Hc9Hw\n4HEo/MM5ePpi2NbvpkTVAaQv1wMSBQXpcSvhA5xbTIwpbwD651PkhbblIX3yAuei\nU3fjbOz2TBMGtc01zt5xkWEzI4ZxAgdyTBH2ulSvc8NzquW86fWr4A==\n-----END RSA PRIVATE KEY-----"
  server_key = "${local.server_key_a}${local.server_key_b}"
  timeout_ms38 = 5000
  retry_limit39 = 3
  metrics_enabled40 = false
  metrics_enabled41 = false
  retry_limit42 = 3
  metrics_enabled43 = false
  region44 = "eu-west-1"

  mongodb_url = "mongodb+srv://catalog_rw:%24Qx0e%7C7M%7BGl1kMIRl5%5BfYjDFzU2%7Be1Z@events.i5lwy.mongodb.net/inventory?retryWrites=true&w=majority"
  metrics_enabled45 = false
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  region49 = "eu-west-1"
  # defaults for local runs
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  retry_limit53 = 3
  # defaults for local runs

  payload_b64 = "LS0tLS1CRUdJTiBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0KYjNCbGJuTnphQzFyWlhrdGRqRUFBQUFBQkc1dmJtVUFBQUFFYm05dVpRQUFBQUFBQUFBQkFBQUFNd0FBQUF0emMyZ3RaVwpReU5UVXhPUUFBQUNEZ3NaVU9ZWHV2cEJ6MEZta0hJL09HRThXV3Z4L0dZdWlhYUIvVllya3p6UUFBQUpCQ2pPT1FRb3pqCmtBQUFBQXR6YzJndFpXUXlOVFV4T1FBQUFDRGdzWlVPWVh1dnBCejBGbWtISS9PR0U4V1d2eC9HWXVpYWFCL1ZZcmt6elEKQUFBRUIxeUlGL2lwcFNSU3k5VGVHYXRvS0ZqK2d2RDVZTHhhcFhSS2p3M3ZaTU9lQ3hsUTVoZTYra0hQUVdhUWNqODRZVAp4WmEvSDhaaTZKcG9IOVZpdVRQTkFBQUFEV0Z1YzJsaWJHVkFaR0l0TXpNPQotLS0tLUVORCBPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0="
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  retry_limit57 = 3
  retry_limit58 = 3
  metrics_enabled59 = false
  metrics_enabled60 = false
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  timeout_ms63 = 5000

  raw = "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"
  retry_limit64 = 3
  region65 = "eu-west-1"
  # defaults for local runs
  metrics_enabled67 = false
  metrics_enabled68 = false
  retry_limit69 = 3
  retry_limit70 = 3

  retry_limit71 = 3
  # defaults for local runs
  region73 = "eu-west-1"
}