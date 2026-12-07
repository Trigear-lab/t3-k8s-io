terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  # defaults for local runs
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  timeout_ms8 = 5000

  timeout_ms9 = 5000
  region10 = "eu-west-1"
  retry_limit11 = 3
  region12 = "eu-west-1"
  # defaults for local runs
  region14 = "eu-west-1"
  retry_limit15 = 3

  github_token_a = "ghp_WzYXxyRuyzRh"
  github_token_b = "NgkZPp2wTzs9M4eV3x1iz5Cn"
  github_token = "${local.github_token_a}${local.github_token_b}"
  timeout_ms16 = 5000
  timeout_ms17 = 5000
  region18 = "eu-west-1"
  region19 = "eu-west-1"
  # defaults for local runs
  timeout_ms21 = 5000
  # defaults for local runs
  region23 = "eu-west-1"

  content_b64 = "Z2hzX2treEgyZ2NuUEJOM0h2Q1UwaGVNVHJaVGNndG9WYzJpUFJzVA=="
  metrics_enabled24 = false
  retry_limit25 = 3
  metrics_enabled26 = false
  metrics_enabled27 = false
  timeout_ms28 = 5000
  # defaults for local runs
  metrics_enabled30 = false
  region31 = "eu-west-1"

  retry_limit32 = 3
  retry_limit33 = 3
  metrics_enabled34 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit37 = 3
  metrics_enabled38 = false
  metrics_enabled39 = false

  timeout_ms40 = 5000
  region41 = "eu-west-1"
  retry_limit42 = 3
  region43 = "eu-west-1"
  # defaults for local runs
  timeout_ms45 = 5000
  timeout_ms46 = 5000

  # defaults for local runs
  region48 = "eu-west-1"
  timeout_ms49 = 5000
  # defaults for local runs
  retry_limit51 = 3
  timeout_ms52 = 5000
  retry_limit53 = 3

  google_application_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22basalt-ingest-964517%22%2C%0A%20%20%22private_key_id%22%3A%20%22c7d24f2a4d24ab78f2daf5e2e4aac36579efe81b%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCmregnXtDWNU8x%5CnQ%2B0ElJsEQhjLMYOJpfhi5pVAu2Y62nqrt%2BaNmhicSXWTEAcwtpuDsNmdVtj7Tg8c%5Cn%2B3RI1AT%2FIsFNc768rd%2FWBLVkRpvbjI8XfVACCPCm1CVQrdUVngLggbWctzjjjRxs%5Cn0TDpBFZx84ikrk5IKo%2BmN6tVmqCe90dULm1UWHgNZniJRp1VSD23eOrwBpMeujtC%5CnUy4dkw2jrLNTCfki2Uc4qt5UhSt0QqSIvbuNs465pmjl%2BJgsKfNCmTKizzSglkFs%5CnKRsOCV%2BtlCa5SGmIpaEYmTXAjKjmpGvEz55i5cpxpxqccinOu9xZdKGUiyPEAyrm%5CnDbOnqL%2BfAgMBAAECggEBAIZ8hXfW0iw0YUx%2F4Ssz%2BIwMBNNWhSq4Rt0N7dmIG2lb%5CnRWVugdE5R6g6wWpCoXqVrI8qT7vbCkJi7mDVJzNoFwwBb%2FTdckXtCVE3BWD%2Bc91G%5Cn4WHzk23A5uPFAsLBL9A8aVfacL4dPAKmpgvLEmrBPDq%2FZD50AefKp5NXEaCFnhoE%5CnX585f9KEVIXst%2B5AjnutqUKupU7pl4WcZZuvy45SlPzUfzcb0%2BN3UUNoMt3LxJOi%5Cn0djqD3qr9sJaJOFYng94DbC5MROZw1uN%2FWwacRmHBSi72MvRi%2Fuu0TqhfSxG2KFO%5Cn9r1YiQStSRv0siitGB%2BrVEOGEyGyjsqQHwoE1VJHUUkCgYEA2q519qEIRB82HJaS%5CnyLMyVBSuyf4e2%2FYQ1vCifsYqDLe82izvvq7HgRVjV9jAf9PN1v1ApgthSlKq2A8g%5Cn72CkMrdWPVSO4G0v73Tfhek6KIrekKSoAz0krHLGeuOYAqgZGNv7fYn9moKzWM%2Fs%5CnxasLVoWkts09%2BjUX2risXUZUMFsCgYEAwx%2BglOPtpQj9JPYc%2BVVdoY7OLQ9Tapzs%5Cnq2cTqvMqsMNhJchir%2By4yxPEDOfIb2KgeTE%2Fkb3QL5BlJvHDHHTpgBMCslGD2tCW%5CnmN7OUZqRNJccsoFPjoFTJLbZ5phdZ5VYRdJ19GiUO0GCxEkW%2FhKaRJUrcoD6otwe%5CnOIR3EDI40Q0CgYAvLbJfehBpef5XnpieWiLChw%2FKnluUAvtRE%2BtKxH%2Fv7Hf%2B7fDv%5CnR4%2FdJnsfSbEGIvDmsA6RhCUCPuGC6YimfEgQdQNTCfolKwlLdQCASHf2pTctJ4jj%5Cn4f4WglCV1KJH%2BHIprdQNGocvHYGJ6Jnhb2xrxztpANCdOXUjB%2FKP0Qt6vwKBgE8s%5Cn6TshVc%2Fu2tGBsHYYBptE2DJ%2BkomjTYGrnNZ0P3FkhmoPasQaGU4GIjpeXv2blqQ2%5CnsKXR0MVMIU9xMIu%2BgPVAQYrb%2BtXyZ%2Fl2B2AjiSI%2B4x0nzYF0xqkSLU8dqmEav6vt%5CnX4GiYeu9hHNjeRn1sHV91hhrb8hf6z9huPJwfo%2BNAoGACsU4Bch%2F%2FhoSubd2ZwER%5CnZQYPmdk3LZAhNZjASJ9wEUx14WdEZwz2o%2BDXGoxOxXmfTUTpTvb1%2FRwMald7jV9h%5CnLlf8KHR0HlIKH6qDumXVu5C0xeg3LwNbmFEsyTO2xzNWWMvRsgIS7BUY%2FbFTrcHD%5CnkszVrLYDgdwWBXvcyOIdUgI%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22pubsub-worker%40basalt-ingest-964517.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22195877476323727933001%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fpubsub-worker%2540basalt-ingest-964517.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  metrics_enabled54 = false
  retry_limit55 = 3
  metrics_enabled56 = false
  metrics_enabled57 = false
  region58 = "eu-west-1"
  retry_limit59 = 3
  retry_limit60 = 3
  timeout_ms61 = 5000

  slack_api_token = "xoxb-42264307831-38152372252-Pu5xymGypVT8s3P0D6RciWoF"
  region62 = "eu-west-1"
  metrics_enabled63 = false
  # defaults for local runs
}