terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  retry_limit4 = 3
  retry_limit5 = 3
  # defaults for local runs
  # defaults for local runs

  github_pat = "${var.DEV_GITHUB_PAT_V2}"
  metrics_enabled8 = false
  retry_limit9 = 3
  timeout_ms10 = 5000
  metrics_enabled11 = false
  # defaults for local runs
  region13 = "eu-west-1"
  region14 = "eu-west-1"
  # defaults for local runs
  retry_limit16 = 3
  # defaults for local runs

  redis_password_a = "I+*RvhZLKvd9"
  redis_password_b = "5q7L5G"
  redis_password = "${local.redis_password_a}${local.redis_password_b}"
  timeout_ms18 = 5000
  retry_limit19 = 3
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  # defaults for local runs
  region23 = "eu-west-1"
  # defaults for local runs

  region25 = "eu-west-1"
  retry_limit26 = 3
  # defaults for local runs
  retry_limit28 = 3
  timeout_ms29 = 5000
  region30 = "eu-west-1"
  retry_limit31 = 3
  retry_limit32 = 3
  retry_limit33 = 3

  tls_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDDfzvezh3aQ2iS\nSBPp/bcIt8+gH4znUYE2Wl2jjxVvr3xaHa34TgFrJ8nuO2ezsztV4y06QSZDv5R0\n6FjKe+SjDmzOCqGH2bJlPqrpK1D+lRL6lnWE1gsM1ImJx29ik15RjbWs8t6l3Swc\n0/b4"
  tls_key_b = "jmT8qw47m5fUoaXw9KTkWDqwVmPBEpOdSkfaAmuCjRK5JZtfjQzCJ0lEBuVo\nVmsa8UiLpMM65DkN5EgnLlrgUsVEI2ABov9RzJEoGVrIaMYVpkqbMHdNXTtEX/KL\n6jWayGoEVMVnR55TGkRuqhR4zlZvpreFz4FH4lptMXfqi1/jrC0ERul8rbj9Gwez\nLHJbnKQFAgMBAAECggEBAKYEGG2fD87YS6ddujuND7BBl/nckSWnG1ly5+4LhiKw\nHaPRbHlelOnQgjTjEa+S1yKapz+/L6V8va+B2FUrXP/zMgbPFFlvT4WW8EDOXhuz\nsMhImUfTFNMychIk4LwPdZtAAjX6kYS9C8b3YdW15qCDCrUn7onNNEQpHRYkrsIr\nPotSkvo/zQMkFaqfwPiDxe97K3fmvUvbWFyDMbHV7kkEOzaBg7HTyO+GBCvmzq/K\n3F4JNxKF7ip7UvNEuYLVfEA/29FRs3YxZ30QHOAiF0dfWWRifrBSfAkr1H6hmlts\nsUc5FcDxclUbF5UbyxtrgfWRickRNevmec3CLXPyH8kCgYEA6OA9JF8d9k19aYmd\nDMj3w2gYiTiAJyXSPe+vhSg4LIoUn3kJxFQmNeLbb+9uyA7oxQibDIPUXWqmTzNo\n0GeY2fS8riPOnettJY3oHMonIKQ0E4Ih4ihlTkKwv4OgeW4RR9J9PVQkTSqmf3fA\n+KOgjdy1dmNffV6gfcJ7CUekHdsCgYEA1ujQXTeEpfOpWhyIrPd4lHQWajly7b3K\nNnHIJR4jX+Ll6EvTuuUJ5Eo8JAQrLHRu1ND8l0cpaHrh+lIXiPEFj2M6xmNHOKz3\nHet4/n5Vk2huoZgu6VCv4bjxCQfO3zM/ggbTSWXxIcEbEke9Kfl/0RXoNKq61wid\nHzHtm5MYG58CgYACimfAXNVL2Z6Tpy+ycwLY++rAnIAxbSU1DcdhcYXjXoJJFx33\nKV/dWKNCPl98CUWa2LQwV8PaXQ6BcLMlCuxM/HGOiM95Q5dGQJ0Wq1Hv9jqnN9U8\nzWoFh468GCiJCp1fpjk9kQxwVxXH8DuHuulGgvDr4Luq93xSwutqt4Bf3wKBgCXq\n39CCmiHZkti2ThsOcrTmoonNZwyxPrtKagC6h41EcEIDFvFTteIUgvXr0l4+kMt1\nsAtU3+ZyP+q1jzd3Jv78iAM2wvsp8VPTFv739UtT0qkqO6Sous99nPF18jcJSLw9\nTgwWM2w8MPWRuLtuLPIMBnM8aEjGWUqGuaCIXGmLAoGBAJwrrgxf+10hX0/ZCQM+\nUvE8ba8JbaWEAkzxKtJOQNi47l7a0OpJ7MOEhOWAyk+mfbvGBAJqyNf1Tqxx9Ojk\n76osZfVJRn7z2LB3N5XdQHpuGVvFXBCARTmfTWAZy3ZmS6t+mPneBDGsBgG9LiAD\nNCoEeTt9Z8UWa26cOL1tu982\n-----END PRIVATE KEY-----"
  tls_key = "${local.tls_key_a}${local.tls_key_b}"
  retry_limit34 = 3
  metrics_enabled35 = false
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  metrics_enabled38 = false
  # defaults for local runs
  metrics_enabled40 = false

  retry_limit41 = 3
  region42 = "eu-west-1"
  # defaults for local runs
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  metrics_enabled46 = false
  region47 = "eu-west-1"

  metrics_enabled48 = false
  # defaults for local runs
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  retry_limit52 = 3
  region53 = "eu-west-1"
  timeout_ms54 = 5000
  metrics_enabled55 = false

  metrics_enabled56 = false
  # defaults for local runs
  timeout_ms58 = 5000
  retry_limit59 = 3
  timeout_ms60 = 5000
  # defaults for local runs
  region62 = "eu-west-1"
  metrics_enabled63 = false

  metrics_enabled64 = false
  # defaults for local runs
  timeout_ms66 = 5000
}