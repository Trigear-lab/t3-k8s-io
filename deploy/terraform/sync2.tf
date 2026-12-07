terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  metrics_enabled4 = false
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  # defaults for local runs

  github_pat = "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"
  retry_limit8 = 3
  # defaults for local runs
  timeout_ms10 = 5000
  retry_limit11 = 3
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs

  slack_user_token = "xoxp-492939896705-99203623519-9926938022286-691428f7faa049c233a51e6e446500ed"
  retry_limit15 = 3
  timeout_ms16 = 5000
  metrics_enabled17 = false
  timeout_ms18 = 5000
  retry_limit19 = 3
  region20 = "eu-west-1"
  metrics_enabled21 = false

  timeout_ms22 = 5000
  metrics_enabled23 = false
  region24 = "eu-west-1"
  timeout_ms25 = 5000
  region26 = "eu-west-1"
  retry_limit27 = 3
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  retry_limit30 = 3
  retry_limit31 = 3

  slack_api_token = "xoxb-841823545894-2829767356026-MTTbn4JGdRUQk12RREJiokHN"
  metrics_enabled32 = false
  # defaults for local runs
  region34 = "eu-west-1"
  retry_limit35 = 3
  metrics_enabled36 = false
  metrics_enabled37 = false
  timeout_ms38 = 5000

  timeout_ms39 = 5000
  # defaults for local runs
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  metrics_enabled43 = false
  region44 = "eu-west-1"
  retry_limit45 = 3
  timeout_ms46 = 5000

  aws_access_key_id_a = "AKIAVH"
  aws_access_key_id_b = "JBXQAAVD3Q6ECK"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "LdDHAP+jwAek6Nr"
  aws_secret_access_key_b = "0r77J3TMs"
  aws_secret_access_key_c = "TeUVS+PSP0OwkPwt"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}${local.aws_secret_access_key_c}"
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  # defaults for local runs
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  # defaults for local runs
  region54 = "eu-west-1"

  metrics_enabled55 = false
  metrics_enabled56 = false
  region57 = "eu-west-1"
  retry_limit58 = 3
  timeout_ms59 = 5000
  region60 = "eu-west-1"
  # defaults for local runs
  retry_limit62 = 3

  private_key_pem = "-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC3XGDScH5bnDRg%0AdUoJZaU%2BBdiLZA3XR8%2FUuGBfBRLgQefsTtTv%2BeLQIOjHHpaQe3c7oUKFPDSatOT7%0AFP3BFBFpSro5vpet%2Fcbzs8cG3xslTaGe673x%2BPOE6CiEUkYFXBBWWYY%2BP9a%2Bz3BM%0APKGqQR0ReaahWOAnifu3C4vQcNUPLODhGwpA49GeuvkHQPU%2BWC3RVXAFAMh9X9tL%0A%2BUVaT4isqTdhMR4BxsEpJc4liaEoqh7cPW%2FF6jZr3RWjMG8stBqqZcu8dCG7l8V9%0A%2FVbkaCZbS9Htrq3cZWEVzQFKxq6sSgxG4uVU1%2Besi%2Fzsa%2FDsmayO%2Bf1YdGmuPiYj%0AtORKLRlxAgMBAAECggEAWSN7nlI522dQvyPF3lOfxUsqPnlhkSrECnGnyAm7Z3Ii%0AwWqBcjhU30FgaIyiPZMIH%2BEBaawfFqaiOr21rsuGu10ssy3IpzkcIxVeyCRmGfhn%0Afc61BJE2MYJ7T%2Fh%2FOdPLzW6wKEr4psJJoYZIQXBuJTSyoPWH4zDdQdtHGQoBSeKA%0AhA63RF7zcyOgSzOdT%2BqP6yWwwoT7qFlCFXz2iYeWZlgMOGDPmt5yNpM8Noc3Iye1%0AuAYLZxmHwUYyu5eS1w0vCdBpiHDo2IF%2FYsBnuOiJsoa5xIgLDo6H%2FzzkLIfWxl7g%0AolDtAUpN9Z6QE9VSrYNyPpKpBhRqFIeLp4AmvP1aUQKBgQDievI6gPr0du97R3B2%0Aw8%2BP825dLNBwqYO%2FtVoDXz%2BnjgQuOztRlw55PxHoE0Gonk6jLiwatJBD%2BAM8SbI9%0AZp27O08ezm0ZTm66LwKzLI0YMcsDF%2FNRRxRb%2Fxk7%2B3aXwNfAVXZyKc1m2E%2FdEg9f%0Af7IuoOQTPRIKl7a4%2BS2pQBvz5wKBgQDPQqZ0YZdbUp0Vr%2FhHrsNe%2FGxcio4k376V%0ASGZFsGHe4vCcH7dyIu7xgx6ktyKLubWx3wUPJxph1FJHpEw6dnmS9qFFZeRwdEbW%0A4ppDF8sXtyS5BHMlHqw25HWVWDc34NOomEkBFVHMEiIsXloStE27sCSz0MY7Ja%2By%0AeA2Pdqtc5wKBgCWzzetLWXuk6Q0ewWwkAMO4BKFiOnjm31XkvM1e59ve2ndPyPo2%0AKWSpyTNXMVD%2BuZyUrSbs9C88dF1u70slcBChOPSp7KOP2QMJnGtzeTGT6HXlYM4h%0ABRSjjPHdVMrCgag1EfjDWLxMOk9VGFYPjfwRMKa7PeuhgfudD6rjT0P1AoGBAKFH%0AFunXCwVIGu5GWSfGiUa%2Fm77DHmr5JH9bsCGoZ%2FAdneePEpuhLVgHlO%2FNhfc%2BUnGP%0AvosU%2FYWEx2XyJlMT3%2FSJL%2BMlr4YGJR2PhUSSHjpdDBlgqg0HejDYw9qro4Q60dkO%0AbziFk3n93lOyM9r8LMTRAy5dVfOulrKEkuDBEgWfAoGBAOFlG1Yh19pIZGoZAnTl%0AO73fchEp98MfcgJ4aCzDUNHfPwOEMTe%2BZhio3zW4tW7F4QHKFoHn4KDfSTWy8KRE%0A2yi4jwVTD3B0kEVHDlGtZW7Dk20D6UnMKsUNqESc3vSougDh%2Bik1pEyd%2BwEfmqaC%0AhvZjxTFil6%2FIkHGpgK66H2Rl%0A-----END%20PRIVATE%20KEY-----"
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  timeout_ms65 = 5000
}