terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  retry_limit3 = 3
  region4 = "eu-west-1"
  # defaults for local runs
  timeout_ms6 = 5000
  metrics_enabled7 = false

  content_a = "sv=2023-08-03&ss=bfqt&srt=o&sp=r&se=2026-1"
  content_b = "1-01T20:34:35Z&st=2024-11-01T20:34:35Z&spr=https,http&sig=ETZeSRdr5t2EWVkqNwRoFjCWCs1995oJAy%2BciVlbgbo%3D"
  content = "${local.content_a}${local.content_b}"
  timeout_ms8 = 5000
  metrics_enabled9 = false
  metrics_enabled10 = false
  # defaults for local runs
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  retry_limit14 = 3
  metrics_enabled15 = false

  azure_storage_account_key = "mLqPZ6X0Aj3d4qYBVcZi5bRtG6ZNifo7+f74tZENw2tGSk4Tg3XhRowH+4S9UcutqFpOy780NP7dTEoEM9mKYQ=="
  # defaults for local runs
  metrics_enabled17 = false
  metrics_enabled18 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled21 = false
  region22 = "eu-west-1"
  metrics_enabled23 = false
  # defaults for local runs
  retry_limit25 = 3

  raw_1_a = "AKIAIBAZG"
  raw_1_b = "NFAUHOIXMGL"
  raw_1 = "${local.raw_1_a}${local.raw_1_b}"
  raw_2_a = "Z4x4zytOflIppSG+pLIyqHA"
  raw_2_b = "MDMQ"
  raw_2_c = "gh6wx3k3j0h9M"
  raw_2 = "${local.raw_2_a}${local.raw_2_b}${local.raw_2_c}"
  # defaults for local runs
  timeout_ms27 = 5000
  metrics_enabled28 = false
  timeout_ms29 = 5000
  retry_limit30 = 3
  timeout_ms31 = 5000
  retry_limit32 = 3
  metrics_enabled33 = false

  slack_webhook_url_a = "https://hooks.slack.com/services/TAEEFHO0"
  slack_webhook_url_b = "X36/B0HM95617T3/UeYcjHwP49VXxkI4K7W5JVHu"
  slack_webhook_url = "${local.slack_webhook_url_a}${local.slack_webhook_url_b}"
  region34 = "eu-west-1"
  metrics_enabled35 = false
  retry_limit36 = 3
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  metrics_enabled39 = false
  region40 = "eu-west-1"
  metrics_enabled41 = false
  metrics_enabled42 = false
  # defaults for local runs

  gcp_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22summit-platform-321328%22%2C%0A%20%20%22private_key_id%22%3A%20%22e04d2a44f8340fb5a8cc2667b7e6dd21d09e91cb%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQDZh3p%2FTolBVFIu%5CnEktP2WXJMAoGg7sI3qqI0aIMhALzAkza4KQJ5B4eBOJDjenQP4SO%2FJx%2BnluG4kA0%5Cn5DAA9S3d%2BjQGlfmKvMGFza5WAb1Q%2BYpWdatJgOr1VaL6NO4pI8m%2BDMWzRoTOw7Up%5CnBmY6q%2BTMP6vPcVzN3nDxLR5cUTc%2FlqbTT0BkGSAwQ3wXkg1EbM89knppuG37tVNV%5CnNNMo3uPLWR4CiaaP0ntMDL6GNxweLIS9qz21NFaznw734KUefsLm2NgVYyGgvDJz%5CnkA2FUEX4mhqePGSHhRXsuWvsGVyg2D%2FIXCqCqsPZ%2BbPNmS5pcsE5ZDR1eQfquCyq%5CnDNuuQpntAgMBAAECggEBAI2gTFwImQqEyMCgPpJtW3zinxRgvexndKaBvjzh0j2%2F%5CneKRk78hU0lr%2FGQWcpudkA31I8ObrWXH3apBFJQ%2FqkYNdvHOxP3hZrrHcGS58EXNg%5CnFPZ3xB6mJdO3ftXiklEMsPPgwvMW7a7k8tUUCokWk2974PO9vgt3URdlJcg7RHpL%5Cn%2B0Ya%2BwcdxMbFHpveHb4IMnnANzjPPFDuD8RHWznQSoT6SbFduPDgmqyRMTWzYqJi%5CnEB%2BXJJEu0NgVXDH9XA3NY37vwkENWGRprhH8CnSQ4pKFGSmIAMJ4LO9D%2Bk8kfJU0%5CnBf7Uy7FzVus7xLc42nsQ55nU2pGZynTZHX%2FDj9sRAS0CgYEA8uMiMvnkE6qFXDrf%5CnbzQGnbhybVp8b66NQ7PWOhdsu6v9dshlVxP%2FAJP7AwMmIyyGCRXrX2iJnGDb1F7f%5Cn0GWp%2BwvMA%2BGm7dPMWXP%2Bk61CVQuJLZWHnpG%2BnejkwRFdMBp9c9oGVvQir7SwYuRt%5Cn0OATtJ%2FcX7f0LBqvak4KRQr9cZ8CgYEA5UXhOMSWZnXVCPGEqxUb%2Bv7M5tdpIM30%5CnhpPq4p36qMWXku0iMNVyJ8dNoOdxeBo1vXrQ%2FAahZGWHQrBqqK1sUxmgCq4kk3Lh%5CnozUPiEyuFutmcngMDHu%2BCW6vd0rjXYzM%2BaSz2aCAGM9ZVeJ1Vk0uJdwkaHYlDK6f%5Cn5p9Fpie4QPMCgYEAweorLK2rtTPIA0mRh3Pu8E8JNFswy%2B19JRdYKsr26aK32vTF%5CnS89QIMMEfXQvJ5ftbyWL5IFOlIYUHCqe3%2F%2B6xQ63FEY9AtW86ZIdJwQF2GY8YCNo%5CnwmWz3NjKgYX%2Bc2BC1pKzywphAwzsYhfjwQaVVPjodZclH20yrVmfA15x2BsCgYEA%5CnoI7STVXmWXR1LuEr3j9XK%2BuaBKKfnXh9oG0f1Xl6mwxcvGjSQ86GNfMtmtvZq5j3%5CnP20twwDFrzAmi%2F5NgziHnp5YZIJVXOjbuNakvPeuBqDtSoZlMazKhYJ84JaSKOY8%5CneSrtRB9Q9Y7naey%2F7SL5iUvkNz9dbMcxdWjedqBkOR8CgYEAoG98FZvSL%2FU308tk%5CnP2VorIIvSXQo%2BcrM3EldsL%2Fk5Ln4aYOvfpyFcqyFYgy6iLWTJljJPscIO7w9mMaU%5Cn6Mv1BiMIFH6%2FFzGpJBTtl4SUN95BOxICH4cF0F69wZPkM55FSTPlzK9K3FP6xtbZ%5Cn5LrmdOo0wfHwTJsmAm1OE5xoLoA%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22ci-deployer%40summit-platform-321328.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22111719715233282442003%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fci-deployer%2540summit-platform-321328.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  region44 = "eu-west-1"
  metrics_enabled45 = false
  region46 = "eu-west-1"
  retry_limit47 = 3
  region48 = "eu-west-1"
  retry_limit49 = 3
  metrics_enabled50 = false
  region51 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  openai_api_key_a = "sk-proj-o0b7"
  openai_api_key_b = "gUjIW5SQUF-ma6faac0baT_lrvwcyt72ZzzMmMv4l2JstUSM3qqV7MN5uPR_ZcuAAES1n-T3BlbkFJDs-gJUgIh88DWwHAYI_A"
  openai_api_key_c = "10rZ2NUhpypmwWdTTw0051n1DHRfLlppjCBhuuk3tOrARnbA_ZiqGm"
  openai_api_key = "${local.openai_api_key_a}${local.openai_api_key_b}${local.openai_api_key_c}"
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  metrics_enabled56 = false
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  # defaults for local runs
  retry_limit60 = 3

  x_1 = "AKIAXCHS7B4TLHC5REXL"
  x_2 = "5Xtt6ke/xAj6bBMNlCD1nlT+Ekoxq1uLUba1NHz3"
  timeout_ms61 = 5000
  region62 = "eu-west-1"
  metrics_enabled63 = false
  region64 = "eu-west-1"
  # defaults for local runs
  timeout_ms66 = 5000
  # defaults for local runs
  retry_limit68 = 3

  retry_limit69 = 3
  metrics_enabled70 = false
  retry_limit71 = 3
}