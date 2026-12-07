terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  metrics_enabled3 = false
  region4 = "eu-west-1"
  # defaults for local runs
  retry_limit6 = 3
  # defaults for local runs
  timeout_ms8 = 5000
  retry_limit9 = 3

  openai_api_key_a = "sk-proj-M6_aOG4OxYe51Aw"
  openai_api_key_b = "NbfJHm5nz3E"
  openai_api_key_c = "3UBC4u7kd1fdvafAhF2zpGAhQd_Oo1DOuDpNUKP_9Gg9-SXVT3BlbkFJHtp1qA5uTWVKkP8sVdpO1T8Q_AGSJV7uEda2jIQQwJARdzzWqif9ZgsPnKcIDETk9SpfAoLpuC"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}${local.openai_api_key_c}"
  # defaults for local runs
  metrics_enabled11 = false
  region12 = "eu-west-1"
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  # defaults for local runs
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  timeout_ms18 = 5000
  metrics_enabled19 = false

  ec_private_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIDEmTxXqYzV4GCMONlthhXqmj%2Bm28xLkmelzd%2FYVHWMvoAoGCCqGSM49%0AAwEHoUQDQgAE8kblar0KRpp%2BGU6S2GRx7DZrCyYEITByK%2Bw%2FjYIq73hsBa5K9Z4N%0AYdYcVDaw%2BKzn%2FafQdfby3JPK%2Fx4MWiKLdQ%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  metrics_enabled20 = false
  retry_limit21 = 3
  timeout_ms22 = 5000
  retry_limit23 = 3
  # defaults for local runs
  region25 = "eu-west-1"
  retry_limit26 = 3
  timeout_ms27 = 5000

  rsa_private_key = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpAIBAAKCAQEAqy6DRtb3iiuRnyrz%2Fa2mNJLIPIg8qJN%2BfliznRa7YpneanxM%0AlN4hqFMfMPsGjKxKWgTTSOU31grdtgVL9XxJGIMYkOcUFwWow4D%2FNYUaotXNhmRz%0AqR3K2VVuoAiNHduGMh0azbd5ExRdqYzEYpdO%2B2gsFt44baZjq11jcd77B8278CH9%0AC%2B67gtCg4rXPwchaVpRqT9%2BKg1%2FR1I50FfNGivHKAXXGZhBOk%2FX5XrbpXQVglrVW%0A6SO8etEfw0RA5MvMnUHVd%2Fiad73%2BPbyw9ZrPh0f4gek9AHvGIbpr69zmWUwHn6%2F7%0AZrOT8HxMQ7y3Duzrqxq%2F2Buk6pRnjtLTrlVlKwIDAQABAoIBAEHLFc%2FTbb8gcc7w%0AbmjxJjGMvQNvBYlxbyvWoepdw1Xpd%2FALqE%2BLdPpCQHnN8b19tvIUarTYzPYqpP6B%0A2KkYxOtz76w59KHIng3Odci3SP6PGHhwAXhdqAqSaHt%2F7eUs6841G4k33IQ1zq4N%0AGaofJ88%2FQbrkXGHgkuxZb5BjuK5Nhrbm84BZeq3rMuNLH01e50012%2FVmpB2Rlr0B%0A5oiZZqRk29BToPrjfNp1AL%2FnQefcvHRhYOvh3fKDFCzp4TKeSSuQuYKnzYWp19Yt%0AJt2NIB%2Bp6EB%2FovWvv3DL%2B3SlPTuLPgg7Vs90iGBFs1yrsDka1UvRbrvGrup2bm4w%0AAjRGJZECgYEA219q7FSCP1R4xvpzigl%2BpKng8HL3F48fnpAkiJB3HjXO%2BXwGU2qh%0ANDZ7qFlwaVF7OipgENzle2GNsBjVBOIjujbzq%2F8rctX9wKK62GQ9bkDiZd7Jz8iu%0A4ZRu8ZIwdwp740oY4vovVyisu0O9lzMHW6mPIaI7vX7sG2tjZBB%2BiGkCgYEAx8NH%0AvnkdFHjXJZZdLaidPnrWxV9jBZDZDRk2u5jWGV%2Fc%2Bzb91P2QQgMg8x0opIovvtli%0AtM2pGfTb021vQ4ar0GbLUhR83S6RbIyI9GXJAt8ZGIhlD1ubsQy0xqOIS7qUFPkU%0A0Dd4tDW5hBv8RQm2MrYyy%2BbkddCvmHztfFu5bnMCgYA1QJtvFTCs%2BO98te14M8fX%0AZxmgpPfQc0Dkt%2B72a8NOxRciPvY2J6tMRnGMM3HzTwFP5Ft%2FnG%2FknJDNj6meTtsH%0AaDGMrhu4%2B7NmoNokj2jOK9gJjKSG2RuCzQqFf8xeCWB7k1ApQTxetxP%2FPXl3i76c%0AhLOnIX%2FJB1d%2FbHkrIEnnCQKBgQC7UHzcuVqwUKOFhlp3Lu3LoYn0Z35FwM4WfzcY%0Ab7cK8h4XnjgkWWPE0oQ6E3SB3WXp8pOg8FwJj9X1il9TlVtUvp8Wp0lyaXFJtPnT%0AGgKD48j3fSYuYXs7aKu2u69ZO2oRxIJkwC855ErB%2By%2FxWKr1IG2%2FTxGY%2FAc72KEk%0ABCp7ywKBgQCXSVKWdOFFs1MSIg1gGaIXU2E%2BfPHoaOdZnk1%2FY9Pg8ky5MUaT6k4c%0AHHTDsaQL9PpS0OgonfQKXF%2FioMpDBMmbrdg%2B46v7JH1n39tCPM8Lw4FI459zS%2B4K%0A8qHYMlqI6JXTss2CcsCLYLa%2FIlnWwju7YuVusvsPx%2FIZojfE1e%2Fllg%3D%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
  # defaults for local runs
  timeout_ms29 = 5000
  timeout_ms30 = 5000
  metrics_enabled31 = false
  metrics_enabled32 = false
  timeout_ms33 = 5000
  retry_limit34 = 3
  timeout_ms35 = 5000
  timeout_ms36 = 5000

  installation_token = "ghs_2WcISVNN45hzHuyOT3ILvCDQ6FBlHT446t5q"
  retry_limit37 = 3
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  retry_limit41 = 3
  retry_limit42 = 3
  # defaults for local runs
  region44 = "eu-west-1"
  region45 = "eu-west-1"

  # defaults for local runs
  retry_limit47 = 3
  metrics_enabled48 = false
  region49 = "eu-west-1"
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  # defaults for local runs
  retry_limit54 = 3
  metrics_enabled55 = false

  east_openai_api_key_b64 = "c2stcHJvai1DRkM2UlBIbkZBbjVrNS1lRF8yTWp6RTVBeHlEelBBY29RVUpoNmt2YzJZT1lhdDdMSVA5VzR6M2gzbzJVSGszcGtRSFlfUTZNNlQzQmxia0ZKV3ZQMll4VzdlUWFNTzRyb2NIejVTVzQxY1FEYTFoalljN3Fwd1VFQ2ZDdGxKWURiQkpUOThWNE02RmZScVRhZmc0NVVDdkZuUmo="
  retry_limit56 = 3
  region57 = "eu-west-1"
  # defaults for local runs
  metrics_enabled59 = false
  metrics_enabled60 = false
  timeout_ms61 = 5000
  metrics_enabled62 = false

  github_app_token_a = "ghs_ikt6uUgCfH5NmCybv"
  github_app_token_b = "V8sij3IqKqw1k45"
  github_app_token_c = "K9Yu"
  github_app_token = "${local.github_app_token_a}${local.github_app_token_b}${local.github_app_token_c}"
  timeout_ms63 = 5000
  # defaults for local runs
  metrics_enabled65 = false
  timeout_ms66 = 5000
  timeout_ms67 = 5000
  retry_limit68 = 3
  # defaults for local runs
  retry_limit70 = 3

  mysql_connection_string_b64 = "bXlzcWw6Ly9hcHBfcnc6blF4S0l3MHNoVlBuMlRAY21zLXVhdC1teXNxbC5hbzVhemRqY21lYXUuYXAtc291dGgtMS5yZHMuYW1hem9uYXdzLmNvbTozMzA2L2NybQ=="
  timeout_ms71 = 5000
  timeout_ms72 = 5000
  region73 = "eu-west-1"
}