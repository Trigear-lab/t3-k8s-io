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

  private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQDFwHYwUCJ4GNCg\nBwRsjJmKzc/qYdqCjLOrC/1sZ0m/++EZvR9IdNngSxy6Wk6pp6OHn+WI5Qg/vTJ1\nSscclgRVsx7TyMzUZpgEUCaKL05/4BcxiS3Y9IiPtj/H1wfupZiKRak1U409fzZn\nGDhDtvb0eiTh4fbCJLQC/O6L17hTS0yN4gapghPVe4+SquxiuQFMipB0RWtLAIn1\n97Tn7hAvpfXMaf1R1JNrbHtQ5HHidnavQnHHqpzpbI5kWTcw70gkbkKfb0AtMZh+\nNudP2bhLMZjk6/ATLeVw/rLnJl9F1iOp0TNauXhkviLLEPHf6+6d7rGWoimsn/dm\nTDNPuqSLAgMBAAECggEBAKmIc4q92J8vXwQin/dTnnqyMXKWC5fqeknE0LGz5zUx\nAm1nhr8+dl9k5a8ZpuCpuHeYbFctSyIh2HVX81Wdgv/ZvS8BsiDSB7eC41eKcPkO\nK7QrD+Q02DKkow93WPSOgTThvcva4nZ7bi96QxpCbHtxj9cbOsp8XttE7llzSjIV\nFQpo5BSK9tC7V6BbwW6/bps2NGk3I60UdW4697iwmDov3TeHDsUyZOwUrjz4dB35\nOY2NVowc5lc8WjAd1kPQr9W1Ubr6mqcsIfMh2Rr7KfanTRQwscRX5NPxj8nzb7NY\nyQEdvv5N8rgRO+MtHQadgXjgwhsKjtzEFuJsEP0CQzECgYEA57qWx8Szx5aGsN+5\nlwCM7VZPCUjXIVGI1UP7s42fdU54EsQdnm1b5PPzZqsozg6QcSMrg3Cepa4c3HuP\neYLI66CCcyGrwg/+AE5y3DBf6Mtiq113EUMPoeaZsKuY5dXjNL0TtLJf8bwKCOHD\n2LUKKln3CVmszbm4Zu4HpVHvBYMCgYEA2nbWFK54imfH620jJRC8l0hk2yafD5e2\n6NlU2aw/Wu1j0Z7nTejhmJk1zxGNSZwKVDt4NGNAUQKJI8s3kOuGQtMdZBibI3PK\nuXAUeLWJ8eaV1UchcXyyczghyQCQlC8o3ZMUuwsEr6lo8/7wfAdHz5TwDqXs2lUG\nvZuEIejEPlkCgYEA1LLtEYKYrhuZmCJS3KqxsGvnchM8/CU13uNe1ompEuiqyDbh\nJPkmPzo4cUWr16+An4hzuVsXE+aEMVDs+dC1Eaqr8ne2ixNYxvk67qcscaa186t/\nzgVrBOWArqxjVJuFyHPA8bxE2sMJxutLc8+A/CzF1vxL5C2TeE8GD5XsOncCgYEA\nvNOWes3K9qZ5UG5GwFTVDVXPhvS86zdRK7Yd9v9Ay5EAhED64IZ35/QVZGNhYcxz\n"
  private_key_b = "yRaV8YIQJ3UvoDaYUrSgmcXsU4ZJIb2F7f6IU0VmdCXAQFZ4+6SygZB0801/qfWR\nNuNYOctuQ38EblFe/3UzhqLPU3nrXVO8vcpbzQtqBBECgYEArxhNoXnqD3x0q/02\nNiSJhe85FyDEjg2xMz8ARSLJQAYs6CTtZVVSXCAQlXCYRAoSe9zCf2S2Mmq50h5l\nxiHdORQ6bMtsC8OBfmeFIDSXL8cyIKBORVbFw5U2RhDMaxVOF+ymuwX/kh0kL1P9\nl4u9r8imFKN/+9NCAISsp21A1KA=\n-----END PRIVATE KEY-----"
  private_key = "${local.private_key_a}${local.private_key_b}"
  timeout_ms71 = 5000
  retry_limit72 = 3
  timeout_ms73 = 5000
}