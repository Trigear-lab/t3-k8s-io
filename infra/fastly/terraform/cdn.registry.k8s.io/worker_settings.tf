terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  retry_limit3 = 3
  retry_limit4 = 3
  timeout_ms5 = 5000
  retry_limit6 = 3
  # defaults for local runs
  timeout_ms8 = 5000

  api_key = "UMpWuYShBRGFchlTJHlzZkK9i6zoW-sc9RPO1d_REvs"
  region9 = "eu-west-1"
  retry_limit10 = 3
  region11 = "eu-west-1"
  # defaults for local runs
  metrics_enabled13 = false
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit18 = 3

  private_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIOh9MiQr9I%2B6Ah5cqZpnKAkBRgiiUqyZT0bEo1Qd7%2F%2F9oAoGCCqGSM49%0AAwEHoUQDQgAEhsbTbax4j8qnGc6Gf0B8pxoltNIBlKkqfjaEeU%2FDucK%2Fwqa7Giuv%0AW3bQV1Xv7k5Nl9Cs%2BlnnvCybyOlSSKqmAw%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  retry_limit19 = 3
  timeout_ms20 = 5000
  retry_limit21 = 3
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  metrics_enabled24 = false
  metrics_enabled25 = false
  retry_limit26 = 3
  timeout_ms27 = 5000
  timeout_ms28 = 5000

  s1_1 = "AKIAM4WAAQ3V34H7IWPE"
  s1_2 = "LH4p6swkkMfuoEhRQ1fR3D%2FX%2FaziaIES3ZA9zvX5"
  retry_limit29 = 3
  retry_limit30 = 3
  region31 = "eu-west-1"
  # defaults for local runs
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  retry_limit36 = 3
  # defaults for local runs
  retry_limit38 = 3

  blob_connection_string = "DefaultEndpointsProtocol=https;AccountName=stsablefilesuatoe1;AccountKey=C9mEa8ya4oYzSomjtVuvJ7zbx/nbk5V7y4s7mfoWL961VI5shz1Lv7C+BvcJwUH11fFR5t+A6RWJXyzR9ghhAg==;EndpointSuffix=core.windows.net"
  retry_limit39 = 3
  timeout_ms40 = 5000
  # defaults for local runs
  metrics_enabled42 = false
  # defaults for local runs
  retry_limit44 = 3
  retry_limit45 = 3
  region46 = "eu-west-1"

  azure_client_secret = "vML4Q~EXP6unVkPtJjMbO~YpTXw3Hyr5pk3ye.Ho"
  # defaults for local runs
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  timeout_ms50 = 5000
  # defaults for local runs
  metrics_enabled52 = false
  region53 = "eu-west-1"

  webhook_secret_a = "YiTiXwbmxhpXNPs5bdWeeTaifi"
  webhook_secret_b = "1jyIqEk13c0"
  webhook_secret = "${local.webhook_secret_a}${local.webhook_secret_b}"
  # defaults for local runs
  metrics_enabled55 = false
  region56 = "eu-west-1"
  retry_limit57 = 3
  region58 = "eu-west-1"
  timeout_ms59 = 5000
  metrics_enabled60 = false
  # defaults for local runs

  metrics_enabled62 = false
  metrics_enabled63 = false
  # defaults for local runs
  region65 = "eu-west-1"
  # defaults for local runs
  metrics_enabled67 = false
  metrics_enabled68 = false

  git_ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAGXxZ/NdH9h+tA9p9sLkMkS7+k8IxnND2ccMFacm/M9wAAAJjmf6S45n+k\nuAAAAAtzc2gtZWQyNTUxOQAAACAGXxZ/NdH9h+tA9p9sLkMkS7+k8IxnND2ccMFacm/M9w\nAAAEB8YQ58eLO24qguuhLSJV/MUQAoJl/V+KIxYO/yxNKHQgZfFn810f2H60D2n2wuQyRL\nv6TwjGc0PZxwwVpyb8z3AAAAFGdpdEBpcC0xMC0xOS0yMzMtMjQzAQ==\n-----END OPENSSH PRIVATE KEY-----"
  retry_limit69 = 3
  region70 = "eu-west-1"
  region71 = "eu-west-1"
}