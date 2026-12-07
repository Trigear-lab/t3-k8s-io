terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  # defaults for local runs
  metrics_enabled5 = false
  timeout_ms6 = 5000
  metrics_enabled7 = false

  meta_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6Ikp"
  meta_1_b = "XVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLnBsYXRmb3JtLmludGVybmFsLyIsInN1YiI6InVzcl92djlvVVFiaExwVmt1aG1TIiwiaWF0IjoxNzYyMzU0NTIwLCJleHAiOjE3NjI5NTkzMjAsImp0aSI6IjNkNTgzZjA0LTJhYjktNGVlYy05YzhlLTg4OWVhMmZkMzQ5NyJ9.oW8ktO5fsnViW4QAnA8G6AVas0Mc_trp-IbJReBIghg"
  meta_1 = "${local.meta_1_a}${local.meta_1_b}"
  meta_2_a = "3OvxNtxKHoKQ"
  meta_2_b = "BrTHUcdXe2pePD22Tafk"
  meta_2 = "${local.meta_2_a}${local.meta_2_b}"
  retry_limit8 = 3
  metrics_enabled9 = false
  metrics_enabled10 = false
  region11 = "eu-west-1"
  region12 = "eu-west-1"
  timeout_ms13 = 5000
  # defaults for local runs
  metrics_enabled15 = false

  huggingface_token = "${var.DEV_HUGGINGFACE_TOKEN_2}"
  region16 = "eu-west-1"
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  timeout_ms20 = 5000
  # defaults for local runs
  region22 = "eu-west-1"
  metrics_enabled23 = false
  metrics_enabled24 = false

  id_rsa_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEA4r2UejoFKFFFLd2XsuHaZJCvL5aYlzUautuDsHlceIm+OL6g\np7nebAbLHER6M6AjxNYDDfDc688iYguFD1A3rDMk6v0qWaQW0w2CyjOn7AOWyYW0\nldZlpwlHXuUzAruRjRTpA4kWvq830n3cFn9td9u8Bx/gyJHkblTOBsJYv8r1khe3\nbwbj4knwO7CpD92tvyUBy1AXAxceICelawUld7VcRnDTPee0nDJZMPAv0Q6GQLdU\ng/ofmsNhE1nPtlKXqz/KC+YNS6VvfjwRRVfMbnbHdW+1YAlPHNO0rqIX8hMFYiwX\nXfunTTlJ5FpDqQsh1xAOL9t58wQ4uTAF0+7eYQIDAQABAoIBAEeYgUfPBk3iy6td\n60bK1kEnBopKTUiBtj0Gj6Cr0a0mIXCdkPElWbxWsM/uN4ARsvm2ciR2x+uV7k9z\nP8LEG7A+PgwNgM/pZmOiQohCo2V9BKIBnDIsDtEdtvGaAe989srLrYA2S35OqZvH\nrjVUa2aLdeXyBPKQTscf9CZiO8/jWEkpRcjYUVZfy249+KCS0kh+pheJ5vv8A79h\nktUbFW15fAZJdpx65Jsg1lbkxac4VTBB3naLZ14cVqb2Z4uZb9KXXmnzmQIG0m0F\nwVZG0/eBHkJhdrTz6lTw04Am5AXyRIZIzYw7l9KDLYDopdDJ32XdTTA3enLM4CcR\nv5qOH7kCgYEA+KZAPAWfBm+eX5B7E2A5oRvith5yCyF5p4idIsSxNY2Z1INRyphF\npdaV92cNj85U6WOz7NlA2OroxI7hSmU1A/lgEe6rfjIhIu3i/j6l7ti5ioRyDTig\nZ1ytXtz/W8LmX6vWJzp4lYag79vzESqefu/qda1r50aaPK8PMuXOb2sCgYEA6XGG\nfdW/UulwoiLEew66pwhwp2O7TYvsSvrvmfKhsWkedL0j3zsA4Nn64FHgGDrDwG8s\nPoRG8mYUGeQiCwUMUIV5FEKDlXzUxwk7h0+IGVTaiO26eGXTJ2yutGsNfgxPYOY+\nVjWPJID10yQpQqgxGyZT8r9j/FdDIO4F6/CnWGMCgYEAqxOf0GxBrOjxO2kp9PvY\nystn4cvyxUvD6wvo"
  id_rsa_b = "qXpRPrptY7TyeoToLqEEz5Lc1tusumO58LTNlDGT82EnCsu1\nfUV/3vaqkYomGGU6L5mlCz+b8P0Nh6E1Y8h1FHbTTyw62wpcruLhAmf9pOpdQ6ti\nH44sb8jhG+AM0MHVoDxTG38CgYEAv8AIgQQ6C5jEc+mrCommt90u68/34lK03UIR\n"
  id_rsa_c = "3Zp3RoraAXn7JToKFqf2cpvOPxjGAiNPbGqq/CDtEfdaH0MeQmXgdsvL2daX0IW8\n6ABkAqq4dxEOwiahsxiKyJfGlWr3KNj3C0kjMxDa23wwiBgvfeWVvyeGsZfcBAh/\nxLYAP5ECgYAqKdDLaRadU1QodzrCpMnafV7CsQi+eHYi+5ROIV4wZdnhtzfaK97+\njpk/vRKQwCvzvHkXYhbPt/NW5vLLMrzL31dAHhX719Ykj0Vd+Vmzk+IXN1zsuZb1\nRm6iMAnCLrRXkfJTa4WVOAJzML3AR3x8HqCgYH+xdqX9nLKbhMbJ9g==\n-----END RSA PRIVATE KEY-----"
  id_rsa = "${local.id_rsa_a}${local.id_rsa_b}${local.id_rsa_c}"
  retry_limit25 = 3
  retry_limit26 = 3
  retry_limit27 = 3
  metrics_enabled28 = false
  timeout_ms29 = 5000
  retry_limit30 = 3
  timeout_ms31 = 5000

  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  metrics_enabled35 = false
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  metrics_enabled38 = false

  # defaults for local runs
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  metrics_enabled42 = false
  metrics_enabled43 = false
  region44 = "eu-west-1"
  metrics_enabled45 = false
  # defaults for local runs
  region47 = "eu-west-1"
  retry_limit48 = 3

  retry_limit49 = 3
  region50 = "eu-west-1"
  region51 = "eu-west-1"
  # defaults for local runs
  region53 = "eu-west-1"
  # defaults for local runs
  region55 = "eu-west-1"

  region56 = "eu-west-1"
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  metrics_enabled59 = false
  retry_limit60 = 3
  # defaults for local runs
  retry_limit62 = 3
  retry_limit63 = 3
  metrics_enabled64 = false
  # defaults for local runs

  timeout_ms66 = 5000
  region67 = "eu-west-1"
  timeout_ms68 = 5000
}