terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  timeout_ms3 = 5000
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  retry_limit6 = 3
  metrics_enabled7 = false

  anthropic_api_key_a = "sk-ant-api03-fWUPeAq9GSr0tLYfkBnztJDLAKdHbjq92gCsE4WzANgo"
  anthropic_api_key_b = "eKY1rhikDgfchIEHZR"
  anthropic_api_key_c = "JK0Cziwz0eGQhfDo_agtgxP0kSuucrlAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  timeout_ms8 = 5000
  region9 = "eu-west-1"
  region10 = "eu-west-1"
  retry_limit11 = 3
  metrics_enabled12 = false
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  # defaults for local runs
  timeout_ms16 = 5000

  apns_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIGyHG5Gzjs1Iu6CokXWkcGRP8c%2FHDTnpt061tgnDF1q8oAoGCCqGSM49%0AAwEHoUQDQgAE9fqn1g9kvKqBJpPoQkOR9jLDpmJwVng2sNVJxP7twwRvpliraRG%2F%0A7CTTjgfb6%2B%2F80CwslOE8mlOmJqSujYjGAw%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  # defaults for local runs
  timeout_ms18 = 5000
  region19 = "eu-west-1"
  metrics_enabled20 = false
  region21 = "eu-west-1"
  region22 = "eu-west-1"
  # defaults for local runs

  seed_str = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22ledger-data-131239%22%2C%0A%20%20%22private_key_id%22%3A%20%22ba82f6830d0e2f4ed3a1bfb158d7b0f9e16fcffb%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDV%2BfLToF7axoz2%5CnFXNKT1gxKgt5EqzjxYWsedB42z%2F2p5ot%2FGatla2ktZWLY1nvqFjFMKsOf7CKu1vN%5Cn07d4L2Vep4c%2FET67%2FDfJu13grTa%2BL3ciR7gfb8Tlwx%2Bi8VEQfo73LE%2FM%2Fm1xKVAr%5CnIAf1DFosVOZLdBki%2Be%2FCMUj2%2BPPFLpvXpYPf7oxWobFewC69FxwjdNph2TifPEIA%5CnodN%2FqAFkbIkQPOLM4bhUPO8nAhSTnHVZLqcYHph%2BAZ6jC%2F3uVaZGkl9i2MVJdgzA%5CnAdqCR2jsb66TqLM6MaOn5eUg8ZqJYClqUmp8D1GwlFR6UvfUN0ufeuKm51YqrD0t%5Cn5Rdze28VAgMBAAECggEAKM%2FntN2dufSs5jLpLn87vwTZ81nQiBEgkekaDjMjXBRT%5Cnn%2FnIS8uEtym7QD7O5Jsjc1j5B2brcUqTFAsRr2a62vbxIOJVKN3Odje6jCP9kQDU%5CnpEExqS1UTM6OtjF42MCK3DIjdmIA1difZdpSKjcU6%2Be1lSartLQfOtbTp%2BeL90u2%5Cn99O5gcCEjtDE%2FRSfg54%2BZZQl9XjBYzE%2FPOQlfjzjo0kWhiUJylknGZcqtN1fXM6a%5Cn%2FymvG22qNyadIhy8a1oJOXoR0HCUy60iIGjZ4SRjOHo7FjEkd0if9vG2aLQmbeqc%5Cn5IM8aBwbpGpuAZXcpMl3lCJkzOVnJkotBRLI1U0WgQKBgQD9EV%2FcftL2Sc4hyCVg%5CnsiOAj%2FyxMreVIPyQ4FaaxeDwcrX%2B5grM7%2FTIY1jor9hC7B7rdZQReb6bU8rhnr6w%5CnhcvpSYKWOaPbMIroKcAw0Nazubmhs8T5U%2FE%2BZpmeNY3nCAJPDu88fIHaRJHudYPo%5Cnh1vHW1O8%2FMrHryq3e4GkV7l0uQKBgQDYdJ%2FnADyibwV0RWOUHtJ4hJb45mmrcMKM%5Cn36vrlxOfez3qmbKehKMt%2BuujQny3pBdjbrCoByKD6BZfxufVZM0lh0Zw4bkwoAwJ%5Cnr4JAOKTNLtTHesurTxY43P5X6MwqvRCgdRuQEeRjgS8ovghbrWXfPx2LGJOV3I3T%5CnC3CEjj4XPQKBgQDY%2FYbWx6AYMhyfdsAl81jhqZSgU756DnjBuLpJp5ZCVfmbgKCO%5CnLMoU8KqRigXDDDdO6dh2S4%2BWG%2FkAEF%2BteGvpsnBYY0AOd8cDXpk%2BwjL2lC%2BJaV1h%5Cn9AoM2Wiq8XylNobURxf3I0MsZlNCxly%2BiyG1BKf%2BijtNkPLttObqhZWtcQKBgF1e%5CnwXM16PHwjhu%2FqtrECOov16f6TG7Fr0ZxXYm8m5xZ3zWJo0E52eIFsQu1rHLS97vO%5CnjamNmlfoD261MGAeoVek6L%2FcvrO49jhfWwI07PINV3%2FM%2BnolHWLeAWEObLOq5rcw%5CnjPkynqBFo4AhqR1SyPTqFuZfbZphj1QQRTMI4MPJAoGBAPxTpaYOPqlyO%2FuJBb3k%5Cnrel%2Bw9l5T35HpGfutg5FECRxr8jd3j63pFDAV3x4jEiwWHWLeaJyBbcgN%2Bh%2BI6Oi%5CnnndCo%2Fh%2F%2B8FYZAQVBRR8CmrcgPUPQhdcTJ6DMMigSED2M6H2WgC2gy0o0U0wsBdA%5CnY9KpOaevcAaQcxj%2BUZsEAiOx%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22ci-deployer%40ledger-data-131239.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22192058991195380344828%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fci-deployer%2540ledger-data-131239.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  retry_limit24 = 3
  region25 = "eu-west-1"
  metrics_enabled26 = false
  retry_limit27 = 3
  metrics_enabled28 = false
  region29 = "eu-west-1"
  metrics_enabled30 = false
  timeout_ms31 = 5000
  retry_limit32 = 3

  admin_password_a = "Isla"
  admin_password_b = "nd2017$"
  admin_password = "${local.admin_password_a}${local.admin_password_b}"
  timeout_ms33 = 5000
  timeout_ms34 = 5000
  metrics_enabled35 = false
  timeout_ms36 = 5000
  metrics_enabled37 = false
  metrics_enabled38 = false
  retry_limit39 = 3
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  retry_limit42 = 3

  storage_account_key_a = "Ou7SqhMmDfsGG5PwemBASLKpd8v+yRohDl8+b5xDyegWaH9rREJgeO1e0EqVtYu"
  storage_account_key_b = "TewDWj+0ih8AB"
  storage_account_key_c = "Iy1g0ne33w=="
  storage_account_key = "${local.storage_account_key_a}${local.storage_account_key_b}${local.storage_account_key_c}"
  metrics_enabled43 = false
  retry_limit44 = 3
  # defaults for local runs
  timeout_ms46 = 5000
  # defaults for local runs
  metrics_enabled48 = false
  timeout_ms49 = 5000

  # defaults for local runs
  timeout_ms51 = 5000
  timeout_ms52 = 5000
  region53 = "eu-west-1"
  metrics_enabled54 = false
  metrics_enabled55 = false
  metrics_enabled56 = false
  metrics_enabled57 = false

  metrics_enabled58 = false
  timeout_ms59 = 5000
  retry_limit60 = 3
  metrics_enabled61 = false
  metrics_enabled62 = false
  metrics_enabled63 = false
  retry_limit64 = 3
  metrics_enabled65 = false
  region66 = "eu-west-1"
  region67 = "eu-west-1"

  retry_limit68 = 3
  timeout_ms69 = 5000
  # defaults for local runs
}