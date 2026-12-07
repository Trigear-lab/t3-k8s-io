terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled5 = false
  retry_limit6 = 3
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms10 = 5000

  gh_fine_grained_token_a = "github_pat_kfvtmT9DO4"
  gh_fine_grained_token_b = "UMhP8sWoZN"
  gh_fine_grained_token_c = "9A_ZzVqJdTjb7UXOsKfrPEtaO2ODN3i0Piz9Elpvhdgcby0lXfROw6nL5KVbME"
  gh_fine_grained_token = "${local.gh_fine_grained_token_a}${local.gh_fine_grained_token_b}${local.gh_fine_grained_token_c}"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  metrics_enabled14 = false
  timeout_ms15 = 5000
  retry_limit16 = 3
  retry_limit17 = 3
  # defaults for local runs
  metrics_enabled19 = false

  slack_token = "xoxp-697630637966-84504783687-8309399461-c8f82fb1d7a2f4a28c9e6b79c52c4098"
  timeout_ms20 = 5000
  retry_limit21 = 3
  # defaults for local runs
  retry_limit23 = 3
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  retry_limit26 = 3
  # defaults for local runs
  metrics_enabled28 = false

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoidXNyX2h1aDZwSkpFYTA3Sk1ocXUiLCJpYXQiOjE3NjczMTUyNzcsImV4cCI6MTc2NzMxNTU3N30.KstiO9iNMTgcQ0FQsh62CLTtTZshZGz2zyGZuTtx_vk"
  jwt_signing_secret = "gG%25%24~%21%2131%5EVUQPZ04%24fio3j%40%3D4f8%2A%3DTm0AdA%26%26DG8aqmkB_0ufwx~iRWes3LYmi"
  # defaults for local runs
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  retry_limit36 = 3
  # defaults for local runs

  google_application_credentials = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cobalt-media-535491\",\n  \"private_key_id\": \"2484255cdb052e8b8400b280866c4c84c48a51a9\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQDDGECEmLAsNYh2\\na1jASCsX+DmW+SGTgKpZ6VgqmFQMbMh5aS8jCWHlHACT3CC48JjjpUuEDn4SFRPQ\\n1tMSXeBoNaSvOAaiVaDp6l/8d6vf1sWYlFHeOLeEI0B47c6dlqkwGDs3qbff6Hqv\\nJpfxtIvg1VkM05WgZvP0rZ4/lmhO7J7Rajpdfjgkpr3JwaSRa4pcW7zD3Ob+5fGr\\nqZZHpfTNHmG95mXfNmzw9IWghtz+L/0+OP5IY8WPzP+hbC5dkJyQlIGKLfa0Doz7\\nhMFtcAUTa0ymLzH/BU82oa1QLpSgxI1Mw6sNNrYadU5LR2QxqV4dyfNAEUhn2adp\\nn2FtFb4PAgMBAAECggEBAKVu6j7GDxXd6zKngmHCkLBJr+QCq+MdRtbpVPcBprvG\\nfxTdCbiHGzkhTqgTELhiZPMc1nVLqMICl4QOtnsrmcAkRNrEAnQjckkIko5OmDM+\\nNt5UXzu2En/9OI2S8hKVkDAVTBm+VAqNY4MkkdHHDJoBr/p9bLLQumuv0bIQA7Fv\\n34gzH8tJJVj5ge0i0RNPQUv947VPvAOZZK0gla35+6gx1412ecsMRWQvGaR2lh5Y\\n4sUVBKhKrKm428F8ysB7KY/tw/zIRT5R+HuPFezhSo+hV3Ss9sqtSw/scNdMWe4a\\n6BXvht72TGkWoPdBrYMGpX6wSA8lVt4ja4ZWv6RdpSECgYEA4xuvdAOqZd05QpB+\\nEYo8IsGIheGYC60I2cbIpLZuREDbtY2GAnSxLpJQoZnm+YOvjfLPyMGTS9m2gRM/\\nKwJAwtSEAsWxoq9Tap1d+Tr1NRRtzRXLJANZjtLuAWJaIoeEtp8fOnrcD6g+ToPH\\nDhZapYronWFj1nWIBe0rayrVfbECgYEA2+n5XmI5tyeyyZLW7rF7u4Vvm7c94YJr\\nYRlYm+RZVT7ERkk3BTNQtDB9Tpm6rErVQ440/FzKtn0CoPJBWsPIynDBRtPez8Qm\\nlm6bq8xF7DBDKtvP35sgWWUnuu3dpzSalQt6yJdqegFEPiOE1CzzKv6QZRQmB+IQ\\nzLqd/gLXJ78CgYEA2myLH6JS5SuSYbHEfiwcUDUgj9r7t+cQxxsHaFtIy/4xEXju\\ntTf0HN1+DR6O5dVAJ96q9uMuPlpCy/tt2niNPpTT7jKi+Nt09+ooMocAxK9EN2XJ\\nfXZ3UQUPAWfNVr5N5rI9f6ogMjLW0f6tmJ/pSKPDu3Gqat2ZGFIVWznUINECgYEA\\ntA9TGrCaSRi8DseoLDAt+1A6HelfRXGfshUqtBm3+1A1LMdtwVhOz/qT3vOIIOH0\\n1CdvwuHHKLwaluVEFakQkpDX78IyQTN91NYjp/rNlaG+nSz1e0RsrEVizm9MeUdc\\n+oQ3uF4h1FuNIMO8Um2rfJyKZfilWvcCgl6aVgzFVckCgYEAsjPl1FuI96TiSxQ0\\nSXS4aKQS0GswBpXZEEdm41Vb2NoeRrkDDMNcnSeO4po7Fo4m61+ZygW1jQ4cSj1d\\nVLozX23RnN8yv6kkxGzgKfdUhl/du6qiVylkW4cSqm+IwDUuogvoFXxDcvbnWyko\\nTJ5WVg4h7e8/dhkTxi8R6GqcEYc=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"scheduler@cobalt-media-535491.iam.gserviceaccount.com\",\n  \"client_id\": \"126642554072498370996\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/scheduler%40cobalt-media-535491.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit38 = 3
  timeout_ms39 = 5000
  metrics_enabled40 = false
  timeout_ms41 = 5000
  retry_limit42 = 3
  # defaults for local runs
  metrics_enabled44 = false
  metrics_enabled45 = false
  # defaults for local runs
  timeout_ms47 = 5000

  rsa_private_key = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpAIBAAKCAQEAvFtzEeED76Tp735abGg5DTbB9Kbyd6s5trYcOypF2oy8pds5%0Ah02BIV6ON0vVBEC66rNToVd9fhsfAb0Fo1j2vBoifWlHPDHN1p5l9JD3PzD0jsr1%0ArrplCp5h9%2Fe3QpOB5fNA5hc8yK47m6a1B8LRVNa5Q0SYO6MZ2VGE2G6bjaX43HqB%0AxcnDSA7uEcrIFuLjYPpAPkHmz67kYdTPrrgJGKuWRC6l3DGU5RmFDwK2RYT9PtE0%0ACAPpkstVB0%2B8FyQvR2eLd517TtkbjQuTNYjsrPVzGrP4%2BVYk3iR2n6F7FNP3Bigk%0AqWvA%2FZUXIOTpR%2FraZCdb0aP1cgLHWAnNUe243QIDAQABAoIBAQCoJNrsMvrYi1dq%0APFlsPP3xFdi%2FFemNeoTi3l8FUg9ZshkV1kXcywtjRo2eP0vBqCc0LTGS7g9Q69Ua%0AMCtATsKz2IDBg6Hb0nn2BSDu2hpdhs5KSlRXzn00pX6%2FZZtrC1MCe8yLmmLgoukD%0AYiZo7zj%2Fi0%2BHBU0Ar%2FD7VxJIQzUJlH99BAGjhfSZqtCJeGGvcUx9OLNJ%2BsjHi2mr%0AGWh7pxI21gNkA5IC%2FwsMbrlfg%2BHYEmZRJFJkxiF5iX1ytff2F32k7RodRi6yMDW1%0AlNPyPW%2B5qjLvatg4GfpBO5eyLJFepc%2F6jvfwwyStr7CaDUeZFXNzEeQjGOUK40SS%0APNqG2%2BjhAoGBAOkGX2pbYt6Q%2B8HiYWKUsdl%2F6w93LtUWkXaXHR5vkhteZW1HDnS1%0A2t1YH53eX1n9fx%2BhJSbhfMETX6BTqncKk8TKNz%2BcdwpvHGKFMdGV6Sro4MGGPtuH%0AGfvI4AyyYaxPzTTovzd72O4qLHT%2Fqem6dgO9Upo3bLeV29gUlGofEOzbAoGBAM7t%0AplEbmteN8fokhVFPj0IJFWtdv9j3yuoADa%2FTBB88STImyaFiwTbaVP%2BqwGjdwrse%0AjZ2UwpJAtjQSHLvphn4tm48yjyl1tVZAwm%2BA0AWTqK33msiCJzdr6rlUmpAqILQu%0ASZXE0lX9gIPXhEs%2BRyNHIsnXjz8aiB0z1u3FlIKnAoGAZE7E9fB%2Bv9XjOZOsXhYp%0A9LlWwyKHu1xqo4TrGPXoC%2FX3bTHgLCc4Hn3XpkpZ%2B0%2Fe0Au7BWCdJjOjv00knPel%0Aoll1rOE6cPhhXJt%2FVXvVkg4K6eNS3YbrjXHr2CtVVipH6FWkMksSl3r6BicjyiPk%0Atzlg%2FFeNaf2NVBePx5q1228CgYAf9aB8YnEV3byDz%2BQvXMRZhKGkRYR99DeI0J1M%0AjKDUWjFL56W4oVIKMMpz%2BmFhUO7ki6F%2FtxweDpSVkj6R302Aa3bdNQfbdWyed74Q%0ADqsSUW36AIYNddysuKQ2H5UHsxn9%2BjAvS4jY8yBIPJ8YJ%2FRAxJng5sQfEO%2F44qrN%0Aani3fQKBgQC9An1ln70iUMrNuDGC7yBB%2FsA20EPb8Cu8G6qegO7vdypNlrdBw8C9%0Aw96CgYlbAZL5LO6vBLvpo668kCMTqgvXJCQjO1n%2FphcdlKrmoqHw%2BvWzRo%2BR7DVa%0AG6Tz4Wkfs21RS4w11JiONwbOAtpXEC5GjNzw2whdZ%2B%2Fwj6kwBud9nA%3D%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
  timeout_ms48 = 5000
  retry_limit49 = 3
  timeout_ms50 = 5000
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  metrics_enabled53 = false
  metrics_enabled54 = false
  retry_limit55 = 3

  # defaults for local runs
  timeout_ms57 = 5000
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  retry_limit60 = 3
  region61 = "eu-west-1"
  # defaults for local runs

  aad_client_secret_a = "Vm32Q~l6xEBG4EgaRB7Yd"
  aad_client_secret_b = "KiiaaWKD"
  aad_client_secret_c = "0wsyHF.Vh0e"
  aad_client_secret = "${local.aad_client_secret_a}${local.aad_client_secret_b}${local.aad_client_secret_c}"
  # defaults for local runs
  # defaults for local runs
  region65 = "eu-west-1"
  metrics_enabled66 = false
  timeout_ms67 = 5000
  # defaults for local runs
  region69 = "eu-west-1"
  # defaults for local runs
  region71 = "eu-west-1"
  region72 = "eu-west-1"

  ssh_private_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtz"
  ssh_private_key_b = "c2gtZW\nQyNTUxOQAAACBHLvSqHeOldVBq5fwjFqS2WpBXe7lO8FtbOc5964FoTgAAAJjODlmKzg5Z\nigAAAAtzc2gtZWQyNTUxOQAAACBHLvSqHeOldVBq5fwjFqS2WpBXe7lO8FtbOc5964FoTg\nAAAEDbnvL4apN5UPkM6m01qYCFAFxfdCaG/KmpqHO1/qkKoUcu9Kod46V1UGrl/CMWpLZa\nkFd7uU7wW1s5zn3rgWhOAAAAFHJvb3RAaXAtMTAtMTY3LTE4LTYzAQ==\n-----END OPENSSH PRIVATE KEY-----"
  ssh_private_key = "${local.ssh_private_key_a}${local.ssh_private_key_b}"
  timeout_ms73 = 5000
  metrics_enabled74 = false
  retry_limit75 = 3
}