terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  # defaults for local runs
  region6 = "eu-west-1"
  region7 = "eu-west-1"

  setting = "mysql://svc_billing:mQ%3F%21b0%2BT%7DzG_P-4%26EyfN1h%29%2F.%3DU@mysql-orders-04.uat.db.internal:3306/wordpress"
  # defaults for local runs
  retry_limit9 = 3
  metrics_enabled10 = false
  timeout_ms11 = 5000
  metrics_enabled12 = false
  # defaults for local runs
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  retry_limit17 = 3

  retry_limit18 = 3
  # defaults for local runs
  retry_limit20 = 3
  region21 = "eu-west-1"
  retry_limit22 = 3
  retry_limit23 = 3
  retry_limit24 = 3
  retry_limit25 = 3
  metrics_enabled26 = false

  azure_sas = "sv=2023-08-03&ss=b&srt=sco&sp=rl&se=2025-02-03T16%3A24%3A55Z&st=2024-11-05T16%3A24%3A42Z&spr=https&sig=%2F%2F0x3uSi46E61SAkpsBUvglXD9XrWFaUQKlEUUHU5hU%3D"
  timeout_ms27 = 5000
  # defaults for local runs
  timeout_ms29 = 5000
  # defaults for local runs
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  # defaults for local runs

  region34 = "eu-west-1"
  timeout_ms35 = 5000
  metrics_enabled36 = false
  metrics_enabled37 = false
  retry_limit38 = 3
  metrics_enabled39 = false
  # defaults for local runs
  region41 = "eu-west-1"

  gh_installation_token = "ghs_QvYYU9HSuqDh0qW9Xp5c7Cg8Pivmk41x5hid"
  region42 = "eu-west-1"
  metrics_enabled43 = false
  retry_limit44 = 3
  # defaults for local runs
  metrics_enabled46 = false
  timeout_ms47 = 5000
  metrics_enabled48 = false
  # defaults for local runs
  timeout_ms50 = 5000

  val = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"basalt-test-276624\",\n  \"private_key_id\": \"4b90e3818aa68937bf76f4c8cd9bb09074aee945\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC7WrrQj7VmQn6A\\nMNFgaSThppDcrtJByduS5caaAl9MTtuWBl878goSdYvnXXbzZAXjZUQdhe0QgxLe\\nhEuOsa4WolH34dNjj4/ZvEMRwEJRvTVeNiMhb8/dPW/hwyRRCMruW6hidp4j+UTp\\nfoKPCKjuge/7NFpZ6rmLVF9UQnmBcBPkPytC24WHDj2UGGGoFN9zXpHy2bVmBrjE\\nWZL31eP62s5G+6GkW4RW7ZohbpA4zeT8nm+lt/bBujHsqXiWZJlPEWTxa50Fh21R\\ncuLOu0nWbOLUH6SDM030ZV5APTPOG3wbYeKU2YvRtV8wY69irSGjUR71C6ItMTGl\\nWIgkX29zAgMBAAECggEBAKnOrvlu9uOrKsp29J4kTigy9qL91FWKZfe7SIi307Xu\\n1zkfp1tGoXhfj6DwZmps4qVaWCVGCDpqAkUptO2s/vNGxXIc/KIFMUUQS92f2rwI\\n+IDeInMgy05ja688VgMYLA1jh7dOeUBzodDbN+v51lrt7BtLNQTAKNEudISDB2uX\\nIyLUv7FzhifI2Xl5kekmzpXUfbobtbllxiPAOX4m2dJ1hv1pJIqW5+u160ELei5U\\nM0iiIz+XWfqSVx5p5opHEUIlUuZH4qk0SfaIo8Y8phEh29JIIv2vsQ7hSp5AstNU\\nD2OFL6B/QkXSVYwmbNj0y/otac86x3tixRFARKvii2kCgYEA5LZOkCZ/6U11K5kQ\\n3mKzJKykwsWMepZFM/v4KEs1OgUT74pyT6NxVDtUZKK85Nu7YtVxGdtPTRy8s2ng\\nbkkCwlF4bchMynqbKjND0kCZ0kGvcdpDDwrOAUURoxOZAUNj9mPT+E+0pNCs5PeE\\nJVC5heY897XfZHFFY6Bi8/++m4UCgYEA0bU1eqlBDOidtxJhPe5m31ND1FQ1gTrB\\nDQgaraSsqaB6tpub0poFEyW5FJJ8ZzRO52D+/NY4MjO2oP2aR1mwPxFk95N5pNUH\\n3+SvB/C70XwzOrbuGQ4ACExYie2G2xCjDl7tv330+CcMLZC4gVHLdDIpkaZJlXFe\\nU/6v4V23JJcCgYABUM8o4x/PPsPSyWGgdd7j8h5MhIhnWB/zyZpG2Q/oUokn0psP\\nvDf1rRWyMoF1q5HrYqDw7iMJpYWsXoqM99yNM5zGvOU8MPJdjsfwGLEJ1ZjlxcSm\\n/H/s3/HXB1DVAgc8LpzUi9jVLeIguw/Giy1WCNoG7sPnNwOYLB8Fmk4FZQKBgBkV\\nYrs0SYqgvFSshyMgQ//Mdt2L4QZ/H55ObNp+SwTTJDp5bG8Jazf6GCREzUqO8C0u\\n5fEaMoiWtO6WxwBn0vQIQZp3cmJr9NAsC1+YxO5uu7X3MY2fphNYBnMhDTNgzxAl\\n/KweBdI04XkFyXv2a66PXXeFe2G7uLu1SBZd3k0rAoGAeUCSjVqV3mAnebs7ay88\\nYv14L2p7zEEIwOf1tteM+B81DrzSdHz0HcX57QpNUeVj6LgnWeie1oYNQbIczYS5\\n6cSmXxccvgAHaWmTo3Irg3ItY9Ne7SnjI1JCdR+VRqT/VFYotjp2F+a9TddmIL4J\\nnYCIgclQsnwR6hQzIdaLWd4=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"monitoring@basalt-test-276624.iam.gserviceaccount.com\",\n  \"client_id\": \"102649008498491509459\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/monitoring%40basalt-test-276624.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  metrics_enabled54 = false
  region55 = "eu-west-1"
  retry_limit56 = 3
  retry_limit57 = 3
  region58 = "eu-west-1"

  user_password = "Thistle+Reef+Tango768"
  region59 = "eu-west-1"
  # defaults for local runs
  region61 = "eu-west-1"
  retry_limit62 = 3
  region63 = "eu-west-1"
  metrics_enabled64 = false
  metrics_enabled65 = false
  metrics_enabled66 = false
  # defaults for local runs
  # defaults for local runs

  oauth_token = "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"
  # defaults for local runs
  region70 = "eu-west-1"
  # defaults for local runs
}