terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  # defaults for local runs
  retry_limit4 = 3
  # defaults for local runs
  timeout_ms6 = 5000
  timeout_ms7 = 5000

  retry_limit8 = 3
  region9 = "eu-west-1"
  metrics_enabled10 = false
  retry_limit11 = 3
  # defaults for local runs
  # defaults for local runs
  region14 = "eu-west-1"
  retry_limit15 = 3

  tmp = "HJXLe%2B5yVkJDmQ%2Fu4Al8%2BmKu61S4CAd0%2B8x%2FxSD73VS5J6gUmJkd1C%2FyANR%2FLxLejdMnGQFYM4HBdvip1PQmaA%3D%3D"
  timeout_ms16 = 5000
  metrics_enabled17 = false
  timeout_ms18 = 5000
  retry_limit19 = 3
  # defaults for local runs
  retry_limit21 = 3
  # defaults for local runs
  region23 = "eu-west-1"
  metrics_enabled24 = false

  region25 = "eu-west-1"
  retry_limit26 = 3
  timeout_ms27 = 5000
  retry_limit28 = 3
  # defaults for local runs
  region30 = "eu-west-1"
  retry_limit31 = 3
  region32 = "eu-west-1"
  metrics_enabled33 = false

  gcp_sa_key = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22quartz-search-704720%22%2C%0A%20%20%22private_key_id%22%3A%20%22bd5879b89f7ec56ba6eb186130d381d3fe43ac02%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC1sVX9RmuQN7AC%5CnrAiyjNKlyp3OHy7rl6L3TcLbyh%2BVjbjXPQhPZ7bc3qNCTpMsJvci6YSvUXrLAYCp%5CnBx9f0IfXL2fvrcbCMZfHST6QaSaKwoFye2WKkwDLxZ4%2BLOk%2BVif9HGFX5H90tj%2F9%5Cn2CuAR4ZnVnUAJCcUmVh7wZpGNfVN%2FyBYCD%2FcMZLqHN5JDizLXe3EgjFAf2ehGdev%5Cn2lDX0dI3H0nvP%2B7TmG0OgCUPPCX3hr%2FcwwPzDKZf6FAE525GVirhuCWHwTNz6yNc%5CnvS7jaPWHFJbRl29LSfLLWYQ8v36UH%2F%2Fi4d510JE9GuBMftO2jQSte%2F%2F89tH%2B4Qfx%5CnRglIUY3PAgMBAAECggEAGe1cX%2FAUmVfY%2FgielRwTUyU%2Br5MzltrknnWyQLrvFuBK%5CnaCyFaw9ZwNrkYSnlRn%2Bo9IpuLLZr11w3h%2BdESt%2FvAn35TvJ1UnDRP9br3p%2BiqFpp%5CnLnT9YHDpxCpHEohGIGca%2Fbt3CJvKtFTtfMPEMWIDg%2BuKdqKyEPZw8fgGk85PWvm3%5CnjniiFIvZfJziakmuN%2B3ojzNc8rdf8PN7rc%2FYo9B21fhifxk%2FaJt1x4XRthmDP7f6%5CnVP6EDwKFTX5DS7bZG%2FYT6djaWQ%2F1kvMzD1VyMhQ3QzlWukoNa9%2Bx8pbdNxROPnp4%5Cn3%2BJ5kyNUCSFFh79GW2THVFr74q6HT058uXnizEtBAQKBgQDYBOoVGeNGNagZV5U8%5CnPd4xzm018qx7VSdHG7le%2FaJxxNdX87HztCHaleXEmQ%2BeGEeAT0H7cJNLvA9CxOO5%5CnHqr0y4IVmg642pXydBOe2lYol9rnvr1qJqbA7pdI69wzM00VtUMgw5lt3XCTE322%5CnBy7O4HT%2BN1AnMoVL21hnn2wO8QKBgQDXUgSHsC%2Bx3avDNsfDLXfWUbtNCkGo1rGd%5Cn5s%2BFyisktHAB%2B6vN9cbEUb5B6iaUwkCBjUMHs5EbIeOKrXN605lB6hBH8Ar9Cadd%5Cn85kYstWqWWtXYMp6zD6EzBfcxLE4B%2BTjw1Flui8O4rIAxF6tRRJdaDp2jtZaRN0M%5CnPLpFS6jovwKBgQCeNUszVRhtDVMl7E0yJ6WaGLNHdYn5ce4oWBe1iFD2vdFxatuD%5CnvwOkUXBMQkV75hBH2sRaYKKgLwWGQyj9JYbTblDBfWkW3ZBAV98e0o2TgVQjskCL%5Cng%2B9REezezU8ieIoWQgD9%2BANgwXN3ZCkHrc8MWLuWi%2FA6JPgXDHh8u%2FeqIQKBgQCJ%5Cnc4YIyGPp%2B0PmflXPNntFiS8z4tQ%2FX65Kyki3c3NPHxBRc8Mc20RjlnsJwNuYItji%5Cn2rZreCmtVFjY8hjB08oF1dFG2ulo1nzM8PBOX%2Fsdn69yPAuFkFRomZCyEa2%2FwupO%5CnqySO9%2BeKbRSMgM6fdXRfxGVtwYj8XvFtGmceTUoqKQKBgGDUz0JrKH5enejMEp7S%5CnTj1V4V2tiAb8hTgizslfrFnAFJrUf%2BjuPb26%2Fmpf%2Be8LGxAZAoR5m0FiuZHoWpt6%5CnwPo6016z8HxvUr8ouMntt033Gten7EKKtqF8C%2FrW%2BRE7qvf0QSbJ%2BAJNZBqFmg14%5CnEP24tB1s%2BPJx9fJ9v9W%2Foixv%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22bq-loader%40quartz-search-704720.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22199171023594130294434%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fbq-loader%2540quartz-search-704720.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  retry_limit34 = 3
  # defaults for local runs
  retry_limit36 = 3
  region37 = "eu-west-1"
  metrics_enabled38 = false
  region39 = "eu-west-1"
  region40 = "eu-west-1"

  timeout_ms41 = 5000
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  retry_limit44 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit47 = 3
  retry_limit48 = 3
  timeout_ms49 = 5000
  retry_limit50 = 3

  retry_limit51 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms54 = 5000
  retry_limit55 = 3
  retry_limit56 = 3
  region57 = "eu-west-1"

  region58 = "eu-west-1"
  # defaults for local runs
  timeout_ms60 = 5000
  region61 = "eu-west-1"
  metrics_enabled62 = false
  region63 = "eu-west-1"
  # defaults for local runs
  retry_limit65 = 3
  region66 = "eu-west-1"

  metrics_enabled67 = false
  # defaults for local runs
  region69 = "eu-west-1"
}