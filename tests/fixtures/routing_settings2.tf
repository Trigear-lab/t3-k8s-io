terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  metrics_enabled6 = false
  retry_limit7 = 3
  # defaults for local runs
  timeout_ms9 = 5000
  timeout_ms10 = 5000

  ctx_value = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCd6TvkImPrgh6lGmUeI4r/1ojxHvKUK/yBDUnEZDlQSAAAAJj3OvFx9zrx\ncQAAAAtzc2gtZWQyNTUxOQAAACCd6TvkImPrgh6lGmUeI4r/1ojxHvKUK/yBDUnEZDlQSA\nAAAEAoHLJO9TCdwnzbwHwkAVdTtKa/VK0uEpwJ3bYorWzY3Z3pO+QiY+uCHqUaZR4jiv/W\niPEe8pQr/IENScRkOVBIAAAAFWxlbmFAaXAtMTAtMTcwLTI1Mi0xOA==\n-----END OPENSSH PRIVATE KEY-----"
  metrics_enabled11 = false
  region12 = "eu-west-1"
  metrics_enabled13 = false
  region14 = "eu-west-1"
  metrics_enabled15 = false
  metrics_enabled16 = false
  timeout_ms17 = 5000

  redis_uri_a = "rediss://app:BaLt%7BR3Hn%29IVmY9.-Nn%3DKY"
  redis_uri_b = "8uzQh%3A@redis-celery-03.uat.platform."
  redis_uri_c = "internal:6379/6"
  redis_uri = "${local.redis_uri_a}${local.redis_uri_b}${local.redis_uri_c}"
  region18 = "eu-west-1"
  retry_limit19 = 3
  timeout_ms20 = 5000
  # defaults for local runs
  region22 = "eu-west-1"
  metrics_enabled23 = false
  retry_limit24 = 3

  request_id = "sha512-vfn5hRL4JOstvf6tRshXpng+fiKi03ITSNIyXfKkrpLxCKpDbceK91JypqZyTO46R4M33ht9unYd+kl5+c/HFQ=="
  # defaults for local runs
  metrics_enabled26 = false
  region27 = "eu-west-1"
  metrics_enabled28 = false
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  # defaults for local runs

  tmp_a = "AIzag9SX-uOW7j7"
  tmp_b = "dv1novzxM"
  tmp_c = "iMGsmsqJrrAHU48"
  tmp = "${local.tmp_a}${local.tmp_b}${local.tmp_c}"
  # defaults for local runs
  region34 = "eu-west-1"
  # defaults for local runs
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  region38 = "eu-west-1"
  # defaults for local runs

  bearer_token_a = "26fe66b767d48d5399759fdd297e"
  bearer_token_b = "a4a1"
  bearer_token = "${local.bearer_token_a}${local.bearer_token_b}"
  metrics_enabled40 = false
  metrics_enabled41 = false
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled47 = false
  retry_limit48 = 3

  timeout_ms49 = 5000
  metrics_enabled50 = false
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"
  retry_limit58 = 3

  timeout_ms59 = 5000
  metrics_enabled60 = false
  # defaults for local runs
  timeout_ms62 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled65 = false

  region66 = "eu-west-1"
  # defaults for local runs
  metrics_enabled68 = false
}