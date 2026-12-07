terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  metrics_enabled2 = false
  retry_limit3 = 3
  metrics_enabled4 = false
  # defaults for local runs
  retry_limit6 = 3
  region7 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit10 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmFjY291bnRzLmludGVybmFsL29hdXRoMiIsInN1YiI6IjE5MjAzODY5IiwiaWF0IjoxNzMyMDQ4MDQxLCJleHAiOjE3MzIwNDgzNDEsImp0aSI6IjE4YzM1NmY2LTkxNDktNDgyNy05OWVmLTI2MGU4YjExYTM1YiJ9.npdnrnM80DqRW3ukG0mGjsm6f56nhmLlPx4i9YXrTeA"
  jwt_signing_secret = "#X^^Ls%jI$qYs_4PCyf$FQjo+GAGH2q.J6gT.i@^+"
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  # defaults for local runs
  timeout_ms15 = 5000
  region16 = "eu-west-1"
  metrics_enabled17 = false
  metrics_enabled18 = false

  es256_private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIIgk9PeLkFX3IVCQm/7BK2znnRsFAsp2ghzPGPjWi8yMoAoGCCqGSM49\nAwEHoUQDQgAEFL2e99acrENwMWQCgLaC2aVwt2y6M1BcSB/YvBQBry1DIwMoxyvU\nRnBpvpsBTn9VO"
  es256_private_key_b = "o33Y+/BHP7E/5mIooqvlA==\n-----END EC PRIVATE KEY-----"
  es256_private_key = "${local.es256_private_key_a}${local.es256_private_key_b}"
  metrics_enabled19 = false
  metrics_enabled20 = false
  timeout_ms21 = 5000
  # defaults for local runs
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  retry_limit25 = 3
  region26 = "eu-west-1"
  metrics_enabled27 = false

  body = "postgresql://svc_inventory:%3Fl%21m4glH%5E%2B%2ANdYtrPl5BEr%3B2Kv@events-staging-db.qto1cf77ioix.ap-southeast-2.rds.amazonaws.com:5432/identity"
  # defaults for local runs
  region29 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms32 = 5000
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  metrics_enabled35 = false
  timeout_ms36 = 5000
  metrics_enabled37 = false

  tmp = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDPlmlqFkARm+86\nYQyQnwIvV6seE7jIQcXapViKBW2GDKm/TfFQFjOOomIzQ93RzUSpeEsmRQIKvSHO\nje2Gasof48rIIPIHdibtg3XAC9d+XnAv46iYjVHK4Bui9Q6MS66Wy18i66xS40Jo\nrlwu4TdIZfRwJrGSsQ6hR2kX/rdgSinZlTG72AS9VIgqssb5oQTW6xpZ6zEyZIka\n72dHtD8PjQhzN+g24sjIIGmf9IdXYvXnY7711iz3rnBLITMRpaEoYuRriGlsL1TA\n3d2ao+Fv6QdhvpdDybWVH/KyMfsBGVtZr4cGj8Y/fnqB6TIsO1BNHX3mf1FUqpAr\n1W4L2AdvAgMBAAECggEBAIY9wYuuOd5pVaoOCn8XpOUSr4DyxgMSra04Uepnmi0e\n0UL6V3wv70Vk81YtpCvBr45cUVS9OZXSOyOFGr5bHrzCpWcIDxwOJxxfb+0yezeo\nQKpncaa9dNBaXuThznehlZTEjZBakYTEnDRv1QMn94UlEY7ZJuoy/8ACGw8+VD26\nbdpJIXnFTahhb62xoatlbRlExXm5bbtBEPyvj6mjSgaiJNgR8PWM8UiDfeXOkJ2n\nK17o6QutZgsRpfCLWeNR7XCKsK+gn/x/shqMMfT08gMWIoOxaHpazwGcivnoGbNb\nEHvbjAvpdnxlqlWDAmwgQSd2GxvNOv4my4dvQTgSI4kCgYEA7B535VcFwTWIk//D\nEA+mA78Mwwq+UBcrtzkNBtyRJa6g5MTRQn7xwI3i64GCi7BQWWONEiLk5gb5JXFy\nAWyXEk23HsXTuQrfgNP1kAaJUEaYUcechXWETE2QUfE9vsNYrEKcXjyTvRsvo/DF\n0fZqs09IMAI8WBFPuwxfUan17JMCgYEA4RDzATJr1VrNBcfmxb/ICDLaGio4cB8s\ncpPnp2R7F6CZiI+3gSimlznnPqZy9YIYKx+SUlvYsCsBoBqeCuER3RTEZccKiDRT\nFHpotrk9sszoXoMTwjr6sFSqXY0UCNo4PMNdv07aYcrOSX3IVCDmF2QHp2lcWEPP\nIxqHExP+3zUCgYBvIvwt/2LfCRKLDsRCiAsNElywZRsk2XMjH4BJLYJIKUTjyNvy\nH4wspNwdG21V0JxRJrFcyv3QY5HblOUjVHhbDidWHalFHKAMpDeeHeV92myReZHr\no1+tBokaeKEmbA4NrqCpHnwvc19eG9MQu5qHYZbJuhOrJCLSGMW4y3XMbwKBgFvJ\n9dE/JwtUhNketddgZ8wwMRMKtQnFLPNtrsRuDmWMchFny4c5dPen/c9nQustq32q\n2poMK0ttvrP1Jw94yzhHB/IaQwlZjaiEY8Bhu+/38azZ+Gz2cNcJMJIGv2z80oK1\nir5DAn1voMIIMnNdF3niqdx089xri0bdwsjdFs0hAoGAcGC7Zuqmc04WOHb2lCCC\nCHUJRrxnxG+JSycSvXfCqBLWgUqPMh8jSiE4p2RxVYD4WiNZEhEZQg5//n8XnT8u\nWY92ffajTm1WTXarsnL3xtw2vylCGPBC6leKMgAEjkyj/SnewVjWjiscthzOReMs\njM9HAKTqerlwFny4z9/595Y=\n-----END PRIVATE KEY-----"
  metrics_enabled38 = false
  region39 = "eu-west-1"
  retry_limit40 = 3
  metrics_enabled41 = false
  # defaults for local runs
  retry_limit43 = 3
  retry_limit44 = 3
  metrics_enabled45 = false
  metrics_enabled46 = false

  entry = "q2QAtKXuIzmX8Xm5nWvg1PTzrfFuLn2SqlEumiDbZJ5kL6Y"
  region47 = "eu-west-1"
  retry_limit48 = 3
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  # defaults for local runs
  region52 = "eu-west-1"
  retry_limit53 = 3
  timeout_ms54 = 5000

  mongo_url_a = "mongodb+srv://payments_svc:Z0z7%"
  mongo_url_b = "24%7C%24_FAW%26VNvand@app-prod.chbne.mongodb.net/identity?retryWrites=true&w=majority&appName=payments-api"
  mongo_url = "${local.mongo_url_a}${local.mongo_url_b}"
  timeout_ms55 = 5000
  retry_limit56 = 3
  metrics_enabled57 = false
  region58 = "eu-west-1"
  retry_limit59 = 3
  # defaults for local runs
  retry_limit61 = 3

  svc_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLm9yZGVycy5pbnRlcm5hbC8iLCJzdWIiOiI2NDZhNTg4Yy04NGVkLTQ4MDctOWM5Ni0zY2Q5YWQ0NDU0ZTgiLCJpYXQiOjE3ODM5OTI2OTUsImV4cCI6MTc4Mzk5Mjk5NX0.I16AQIF0mX8PcKNDL47OPloXreHzgVjwQYTjKNOSY_I"
  alt_jwt_signing_secret = "#R9yW!@&67Q9XpElEi*k28D~vY8d=mDgFhDrNs@y.A*6kHuk!0m@y$o7"
  metrics_enabled62 = false
  region63 = "eu-west-1"
  metrics_enabled64 = false
  metrics_enabled65 = false
  retry_limit66 = 3
  # defaults for local runs
  metrics_enabled68 = false

  admin_password = "ASMP3LW0%x?E$QR9=!&vg"
  metrics_enabled69 = false
  # defaults for local runs
  timeout_ms71 = 5000
}