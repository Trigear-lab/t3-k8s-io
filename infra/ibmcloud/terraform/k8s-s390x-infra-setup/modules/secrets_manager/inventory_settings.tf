terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  # defaults for local runs
  region6 = "eu-west-1"
  timeout_ms7 = 5000

  ldap_bind_password_a = "8ez_Wo1?q1"
  ldap_bind_password_b = "&iTaprzl4fU"
  ldap_bind_password = "${local.ldap_bind_password_a}${local.ldap_bind_password_b}"
  retry_limit8 = 3
  retry_limit9 = 3
  retry_limit10 = 3
  metrics_enabled11 = false
  retry_limit12 = 3
  retry_limit13 = 3
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  retry_limit17 = 3

  retry_limit18 = 3
  metrics_enabled19 = false
  metrics_enabled20 = false
  region21 = "eu-west-1"
  metrics_enabled22 = false
  metrics_enabled23 = false
  region24 = "eu-west-1"
  metrics_enabled25 = false

  azure_storage_connection_string_a = "DefaultEndpointsProtocol=https;AccountName=stfjordmediaf4d;AccountKey=zDJ79ieEriUz7aMjeyd00tcnKD3R+eAOdxARZg0N7I"
  azure_storage_connection_string_b = "KPiebzvhWPHGb271KGHcgK/VOHvOFlHQXe23iG4OwqAg==;EndpointSuffix=core.windows.net"
  azure_storage_connection_string = "${local.azure_storage_connection_string_a}${local.azure_storage_connection_string_b}"
  region26 = "eu-west-1"
  metrics_enabled27 = false
  timeout_ms28 = 5000
  metrics_enabled29 = false
  retry_limit30 = 3
  metrics_enabled31 = false
  timeout_ms32 = 5000

  sas_token = "sv=2021-08-06&ss=bf&srt=co&sp=rwdlacup&se=2022-01-09T22:10:11Z&st=2022-01-08T22:09:19Z&spr=https&sig=Yy34CqGzmGGLna4As4b91eo68d0x4u6q6b4NjHzVI2Y%3D"
  # defaults for local runs
  region34 = "eu-west-1"
  # defaults for local runs
  retry_limit36 = 3
  timeout_ms37 = 5000
  retry_limit38 = 3
  region39 = "eu-west-1"
  region40 = "eu-west-1"

  aws_access_key_id = "AKIAQIST6QTDX5F3LMCW"
  aws_secret_access_key = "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"
  metrics_enabled41 = false
  timeout_ms42 = 5000
  metrics_enabled43 = false
  retry_limit44 = 3
  metrics_enabled45 = false
  region46 = "eu-west-1"
  metrics_enabled47 = false
  retry_limit48 = 3

  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled52 = false
  metrics_enabled53 = false
  region54 = "eu-west-1"
  metrics_enabled55 = false
  metrics_enabled56 = false
  # defaults for local runs

  ci_aws_access_key_id_b64 = "QUtJQVc0TVRKVkdISDVVNEpYSkc="
  backup_aws_secret_access_key_b64 = "MHhPejJvT09EaGV1WmdKWmNKdHNuN3FobEErYkZzbjBLb1laYTVnTw=="
  metrics_enabled58 = false
  region59 = "eu-west-1"
  metrics_enabled60 = false
  metrics_enabled61 = false
  # defaults for local runs
  region63 = "eu-west-1"
  timeout_ms64 = 5000

  jwt_signing_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEAuHpor98HK9jL8JSGRenBKbBJbcankfjN68KjjfhM/EluCSoX\niUjIvj69S/3vpDGWKpImoB9V0ikwNUCFVtjKLCk7bw9YQxhiKcvFCAV2caajnKCo\n2wKGNkqRZNFFOyZBsZF8NGVOjD1vdpMB1U7h3uij2KYLcZ/OvEUQ11EsftrGwsuX\nqkQ48SVwXmXMjkyDVHqut09hwJG2lFuFuhvjWy4QfK0ckCk8KYirIAdL4z2SVoBr\nLe8lYrQXhB376BQeUA82I6XSbL5PImRnsx5jXLNEknHMOdZDnSFJG4lg+/L3YS9C\ntGd108Sy2sXBzUWO6GhduVleAikZ/VJxV3ryNwIDAQABAoIBAC2ko7g371dK6ZKZ\nvOsZXeCJrHFLwHQeYhyd6MeckretF1uPHYmrB3gCn+Voa91tI2FfDc16U0qPRE04\nrIUDWGo6vWjKHCVlqAv9Tb+hUl/mQf7jxUOCyWAvbO/L01xCJ+jePSPdmOSb4rMs\nxjxXqwzy9G8LDjPLvWPZlsQfYmn0HScDEwY3YrVvx7bDXmPKK3sw4KQPVCx78mWQ\nll4bObTTpfWIiAGaAYyvtLLyHX/a0sY5Tp//MomrsWti+6dSLv1R6dBJl4wchxml\ncSp8YPENGvWAS6za3bvOrWKtMuWJrW2xQhIqrp8rsT9nzNw3CWxKlRwUu+By4CPH\nC8bOu+kCgYEA8fHB/wSCdT3rV3D1QXvYBr4l6ai06JtbBtWf4LEkT/iVOTO1ZLlc\nlgLjAnozD2VBmh4SAF5IK/y7GFzcXF1Y+rMA0pmR1iCu5MsZYUsAUJ9gdKCEn9Jk\nPvKRc0DVaHSRPjogUbyVb1eTFwE6kSdFTIpIrYkWG9A2DuWh/LTi8xMCgYEAwzIA\nvRzisvfBGM7ztNAK4KEPq0K8QWrN97Kv5kqCRmMQqIjKSbd54wCQEhmu6CNbXZv4\n8TVULJ2/WpRcHVWvuDdyd0Vg9DPfPkpGeyi0chtvIrIDYllKeeVtosZoCbnYr2vh\n7xEZxMdGnaXmoQq6qAU889xOLzcZoqVFlDKGBM0CgYBF7MZRqv79XYjv+7CWXXGg\n+UHB10V52LSlNAaCDRBeoIyYPK6XTs9Id8seQy0QrQYZwckYHCeltuRn9Sam9z+p\nLST2uPWiOk3xyBUsvl1376gT7PSHsGnSm46YDcvf5Zi4sFn45ZUW2eukAXHo072+\nklTQ+sbOAQ4ungWEIM9aywKBgHPCKbH9eWwNhhSCVwE6B9ljavlz4FUjU/a7n5mB\nQnUftvdb+CtzhfNbmBVD6fh9T2faYe4aZEr5WkwLg/1ZnZYwO9AD8xWf1ZsJTXco\nkqrBHk2DKIKg1YwoxbYs1/I8pwaRgjHXAGM0kupXQsjqpfuS76znT+6sTKWqQfM7\na0NZAoGAKvNtKN/2Nik4UbtAkVphjWlSheOzg8wfmUhCzsLTQy30TPbdckCvaOgp\nDhmECUCX3Lk+TRevyxusGMYtZPVHYmPAAuacFc+0mE92Ne6Hzx52csn6qeIJ8RfM\ns7elVC8Zza0Zl7CbK7SivCG1WpoAm/RR9jVNCjJ/NH/6DEhHyYA=\n-----END RSA PRIVATE KEY-----"
  region65 = "eu-west-1"
  metrics_enabled66 = false
  metrics_enabled67 = false
}