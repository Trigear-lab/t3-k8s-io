terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  # defaults for local runs
  timeout_ms4 = 5000
  # defaults for local runs
  metrics_enabled6 = false
  metrics_enabled7 = false
  timeout_ms8 = 5000
  metrics_enabled9 = false

  param = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22kestrel-platform-817990%22%2C%0A%20%20%22private_key_id%22%3A%20%22f8cddb010d721f697fa99ce28ef3fe455b8324ba%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDIHq%2BG6f%2FZ%2FpKy%5CncTxamUZ%2Fu2h8gk2lJYRVwhkxSldSFyTJLA7r7MgssVmXzfmN1smILgyFS%2F17LH4N%5CnqcmfhOBBJuiXgScn24Ya8l%2B8ExP9%2F1o3e30qOQ7fucZnLLbgQhL4FL9P5RyxDnz7%5CnijZ8BGwi5XKvy6tokwUu8Hi02GPZusb1enJvOfvxXKQBSwLMVORwj4WBWSOChOnz%5Cn%2BpwDsMdwG4gWU%2FlawFifByOepYBOG17%2BHdwfimOe2e1%2B%2BWYhcIlK2C8UxxLF7gsr%5CniNOG%2FZCTADN6WofcrgSsjOdBvVbk4z2JdN9PQKwYX8OxhQPgwYZUJ8UcQO69xuT1%5CnMpT%2Bf355AgMBAAECggEAWDhG0uf3NUenreiDXcEyNf8NCc57ojEOzKt7ZaJLKlIv%5CnkkvM7C5%2B9EzenTBdMi0cvN7oAB9GyHUNwMI3sw3lunMHmDqEY2rADMMKdyPF7XQT%5CndmAHBoUOzIveLf%2BlQul96UVkLTloU5l6eX0tlbBxZ1TVITBdCQW%2FBDlYTQkTw5hu%5CnD8nyj%2BJisBnmvmX17%2BN84EBtzGfMlEsXnAsTqj4QhP44ks1SRh8m0hzUfhXbCsf5%5CnnqGIL8S78oRmS5fCd3erU6KTlpr95N25xtKz706Whph%2B2AFTEJUFf8aETS6h2OEA%5CnvMBCImnUrUqdZC9x1oKYKONSNe2lW6%2FE0p1qw1AtvQKBgQD0tKMqkpOA4fgw1REF%5Cn89Apd93tfAmorgYyYXIlLCvEXTwB701mwy3zyfKLvBPjUR76PtgV2Hr2aqvZBf0K%5CnLnMh21%2F%2B6WxoArvi85JAxA9s687uFyG5syM5DUkzFLlsk9LVbp2Bj1LGvMKwhsI%2B%5CnJS%2FfKj31Ptc6NPCvWUZwwtxBHwKBgQDRWzzJuEJUcKc1j3HMqV2sc2WKVQbP0GUy%5Cn1cW0VWidbhAYK72X%2Bb8rILziAdOyVltRFFg5ebEtASNgr2islxMbL0y9wYO5VwRF%5CnDA2fY1xjUSTn%2FUaea63ZLlvd5UTtadco64YvCbthEpIXFdd65yJWJzchmHVvOwTv%5Cn7rdqd35VZwKBgGy9tOBfQGL%2Bh68Tj7wIa5Fx7dHx08z8gE51FSdFqLFbCSaG8%2Btd%5CngpcaP8kuq9vRGaX0tUuH5qSIJJONYLPcjlcWSGNb0UurI1koCe7z8TLi2xLcfqUp%5Cn4NYifEvRwtBoJEGqJR4E1bDxAsc1Ky44kjxmZiAMa9I24lnZnz7OqNfbAoGACgvv%5Cn0dpWzIiPbaGRm3mxNhpfkBDef9CHWrYpg6rpl0x110MaGRXyF5a9mbbuusssHKr2%5CnROPTHc7FLNmeE1I4p4BQlXaY5KcJXGrkqHZzM4zsUXm1Dtsp%2F5ca734WHbKLkboj%5CnuVQlOtZSTmtM6Of4nNvK6IDReeICLaVuBdzwIhcCgYEA3QU4tC7oRZ23Aj%2Fse1Hg%5Cnur0ZysYNv53DjeMjXggT%2FdAzkKuiQbi68x2Udk8%2F8avu4jmLtGrq7snVxkX%2FAhKD%5CnKYMZmTNW%2FZ0pwvSqmV6Tm1Yen5l2VtJ4fuMCOPgkGDKRl4CkYNA3JlvJmsm5%2FD%2FY%5CnmHoeUqqbm0hqH8XDMHCp4dI%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22scheduler%40kestrel-platform-817990.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22105983846596426909085%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fscheduler%2540kestrel-platform-817990.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  region10 = "eu-west-1"
  retry_limit11 = 3
  timeout_ms12 = 5000
  # defaults for local runs
  # defaults for local runs
  region15 = "eu-west-1"
  region16 = "eu-west-1"

  region17 = "eu-west-1"
  timeout_ms18 = 5000
  # defaults for local runs
  retry_limit20 = 3
  timeout_ms21 = 5000
  metrics_enabled22 = false
  retry_limit23 = 3
  region24 = "eu-west-1"
  # defaults for local runs
  metrics_enabled26 = false

  timeout_ms27 = 5000
  timeout_ms28 = 5000
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  retry_limit33 = 3
  timeout_ms34 = 5000
  metrics_enabled35 = false

  retry_limit36 = 3
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  retry_limit40 = 3
  # defaults for local runs
  retry_limit42 = 3
  timeout_ms43 = 5000

  timeout_ms44 = 5000
  retry_limit45 = 3
  retry_limit46 = 3
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  metrics_enabled49 = false
  metrics_enabled50 = false
  timeout_ms51 = 5000

  region52 = "eu-west-1"
  retry_limit53 = 3
  region54 = "eu-west-1"
  metrics_enabled55 = false
  timeout_ms56 = 5000
  # defaults for local runs
  metrics_enabled58 = false
  retry_limit59 = 3
  retry_limit60 = 3

  timeout_ms61 = 5000
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  retry_limit65 = 3
  region66 = "eu-west-1"
  metrics_enabled67 = false
  timeout_ms68 = 5000

  metrics_enabled69 = false
  region70 = "eu-west-1"
  # defaults for local runs
}