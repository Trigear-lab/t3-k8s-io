terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  metrics_enabled3 = false
  metrics_enabled4 = false
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false
  metrics_enabled8 = false
  region9 = "eu-west-1"
  region10 = "eu-west-1"

  aws_access_key_id = "AKIAOC3FDYJSYUVM5AGB"
  aws_secret_access_key = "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"
  region11 = "eu-west-1"
  # defaults for local runs
  region13 = "eu-west-1"
  # defaults for local runs
  metrics_enabled15 = false
  retry_limit16 = 3
  region17 = "eu-west-1"
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  timeout_ms20 = 5000

  gcp_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22falcon-staging-413491%22%2C%0A%20%20%22private_key_id%22%3A%20%220e797bf80201d34f89613e368e67d42bbe9e6559%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCcPf%2B556VShZAV%5CnEgWS0nF5XoPDfqqnq5FTySdgTKvHkM%2BP36j4ryVEaMncaHWZKhsdYVVxAAWeEaXw%5CnaP%2B7qul7YdgwN%2B96W79b0YWYgmn6bZAmcvRzpeAQdoMbxIMxwYABoDwvuUdipKnb%5CnZDUtbSfz91jcQAyzfobx73Y4gN2eW1bRuTI2BdRHcUGzpZGsWGXMwaE6I0OR7Sar%5Cn9%2BdzXWwUJFM%2B9FzmvnQba7jmlAVIqUiNiiaju%2F7e0%2BsuODG41Rc0mWk2o28EKtRv%5Cn8CqNmDU%2BCfrA%2FZZg%2FlITFMe3eSNLC11bC6ypqcOrASOI2qGTv4srR3UfhuXqtHJ3%5CnJo2B%2BAurAgMBAAECggEAKcZ%2BAMQKNSVXH%2FsgmGBCTPRTgMr2cDx0cBWhvKLjb0mt%5Cn5cckk9GowkDOcGtRvjE%2B7L0grkUWO2x2lPBOKGyLXx0LQ%2BFA29N6N9%2Buu9dq5LW0%5CnzEMCT4WzglNdvOfvODeHtWeVkCEXEC386JdDjLDZ9OZW0RUjED8tb7TaRENYfkV8%5Cn1PX%2FvsL2e8Bh53feCS%2F72pyuLeiDF0se%2BAf9LLBwh1Eb%2B1Z3VF2ad7uYoAM1kFGX%5Cn8SVSbX34c%2Btbzxq0xQEj27%2BYEfPPfHmUmfN6WlBOoCltUQWqAMnUB8Vv3uD0AJYa%5Cn4%2B8PAERLzLJS5HMa5Knl0fB1uemZkhz5xe1ByRUb0QKBgQDNi4Dwf9x04o04R2z%2F%5Cnz6TI%2BhQLF7UpJXUSLRMEMXAAi7KFuqG6s81qH7IDLsgFDKYpbG4QG0T%2Bted3pBMX%5CnuMXbSo%2FqwDR9g6pJD%2BHqCwSbSWBzp3hyE%2FS1Ga25vJhZA%2B7TV1rrENLKTkBrgaLj%5CnuiNrQbZO%2FnbJQouEfHVIZkjteQKBgQDCmEwz6MIUr5rkiUhINymco5HU6r5huGQP%5Cnt1hmqK5GcX%2BecF%2FcJGf9rWOY04rg53rmZ6tLmNYMzG85SQm9dD%2FIcYDPtkNx4ott%5CnY5cI%2B57Diq9hDOIdjzSy6KOHLLpTTkh6JegGQZ4R0YnO6OdA6gEvalC2PsJPWwdu%5CnlkRntnjNQwKBgAFjrwRxKNFVcrTtrqvwAGInZplImL3ldewgh99gYixuxU8oGs3D%5CnR2EvQ6nH2CxIkJr5E6liNc4u9piVcFeZtSStVVm14OT0TeNeix1k46wVC%2BTcPfEv%5Cnd1j%2BCnGV98WqRCQDlCbAn1wkuUTAxJQbfv%2FLmurfx3fGzmCf4r8Rie6pAoGAZ%2F0X%5CnC85gmMlWzrYGKIFB%2FXDzp4JihroQzs09sm6F4yMX%2FcUzlOLnp4qW5L53QsSwypuv%5Cn0FA2YtSEw2oiiFmtFCKDoXxXAm7771L%2FDU%2FZgcmE%2Byn1U7KJiOoFKWFfmNEGri%2B%2F%5CnlEhQflkpeabAndHvHDWGOD3FfL66dABdQccjOx0CgYAOkDjulIy3x2T41eatqiGd%5CnHjydDzGG6eU%2FANn7rTiuJIJtaajCCWLqNhAUW50h7l52LbkCC3NESQuXw3%2BhyUa1%5CnfEJRvjtpuBu%2Fq1kthJ6gOqzjGGlkGorot6R%2FtsIRQUAXwYladSAhul3tr%2BjQHp8q%5Cn6Dz03iwSV5zbdVeVfdOV6Q%3D%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22terraform%40falcon-staging-413491.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22165600093054521156487%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fterraform%2540falcon-staging-413491.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  # defaults for local runs
  retry_limit22 = 3
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  metrics_enabled25 = false
  retry_limit26 = 3
  region27 = "eu-west-1"
  retry_limit28 = 3
  retry_limit29 = 3

  # defaults for local runs
  region31 = "eu-west-1"
  # defaults for local runs
  region33 = "eu-west-1"
  region34 = "eu-west-1"
  retry_limit35 = 3
  timeout_ms36 = 5000
  # defaults for local runs

  retry_limit38 = 3
  timeout_ms39 = 5000
  retry_limit40 = 3
  metrics_enabled41 = false
  retry_limit42 = 3
  region43 = "eu-west-1"
  region44 = "eu-west-1"
  timeout_ms45 = 5000

  region46 = "eu-west-1"
  metrics_enabled47 = false
  timeout_ms48 = 5000
  # defaults for local runs
  region50 = "eu-west-1"
  metrics_enabled51 = false
  # defaults for local runs
  metrics_enabled53 = false
  retry_limit54 = 3
  retry_limit55 = 3

  metrics_enabled56 = false
  region57 = "eu-west-1"
  retry_limit58 = 3
  region59 = "eu-west-1"
  metrics_enabled60 = false
  metrics_enabled61 = false
  region62 = "eu-west-1"
  retry_limit63 = 3

  retry_limit64 = 3
  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
  region68 = "eu-west-1"
  metrics_enabled69 = false
  metrics_enabled70 = false

  region71 = "eu-west-1"
  timeout_ms72 = 5000
  # defaults for local runs
}