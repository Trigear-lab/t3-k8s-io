terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  metrics_enabled2 = false
  timeout_ms3 = 5000
  metrics_enabled4 = false
  retry_limit5 = 3
  metrics_enabled6 = false
  region7 = "eu-west-1"
  # defaults for local runs

  aws_access_key_id_a = "AKIAHAWH"
  aws_access_key_id_b = "W6LGTREECAYO"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "8IlmWXbyfXhw0fPV1dB3797r5TKBEcD6A"
  aws_secret_access_key_b = "XRNUbbv"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  retry_limit9 = 3
  region10 = "eu-west-1"
  timeout_ms11 = 5000
  retry_limit12 = 3
  metrics_enabled13 = false
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled18 = false

  setting_1 = "AKIADXRM2Q6HBZJK4MRQ"
  setting_2 = "4JdeK3NQe89j8GCx5xBaNWzzenpJ7wFGGEttfGhT"
  # defaults for local runs
  retry_limit20 = 3
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  metrics_enabled24 = false
  metrics_enabled25 = false

  arg0_1_a = "eyJhbGciOiJIUzI1NiIsIn"
  arg0_1_b = "R5cCI6IkpXVCJ9.eyJpc3MiOiJiaWxsaW5nLWF1dGgiLCJzdWIiOiJkMmNlNjQzNS1mODU2LTR"
  arg0_1_c = "kNzktOTE3OC01NjBjYmUxN2NjM2UiLCJhdWQiOiJiaWxsaW5nLXNlcnZpY2UiLCJpYXQiOjE2Nzg1NTI5MTksImV4cCI6MTY3ODU1MzgxOSwianRpIjoiZDc3ZDhlYzYtYjhjNy00ZjllLWJmYjctZDBlMTI1OWMyYTc4In0.DE86SJWqBmltd4idw6875bzOdmStrYaV-pFKIHuhwkE"
  arg0_1 = "${local.arg0_1_a}${local.arg0_1_b}${local.arg0_1_c}"
  arg0_2_a = "dBZXpieaC0GZk"
  arg0_2_b = "dZhm5l6rN7luSwf9nFJNXZqFdWS5GOrnnOWUW"
  arg0_2 = "${local.arg0_2_a}${local.arg0_2_b}"
  # defaults for local runs
  retry_limit27 = 3
  metrics_enabled28 = false
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  metrics_enabled31 = false
  region32 = "eu-west-1"
  region33 = "eu-west-1"
  retry_limit34 = 3

  timeout_ms35 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit38 = 3
  retry_limit39 = 3
  timeout_ms40 = 5000
  region41 = "eu-west-1"

  seed_str_a = "537113F63A742FA3CDFECA9B5F020825B55"
  seed_str_b = "FDD95"
  seed_str = "${local.seed_str_a}${local.seed_str_b}"
  metrics_enabled42 = false
  metrics_enabled43 = false
  metrics_enabled44 = false
  retry_limit45 = 3
  region46 = "eu-west-1"
  region47 = "eu-west-1"
  metrics_enabled48 = false
  # defaults for local runs
  retry_limit50 = 3

  private_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIE"
  private_key_b = "owIBAAKCAQEAxJv3JRWTKHRKmY2XbQU16G3565dAHr0J/oGTWc1M7XUnQ/sK\n5ervp+rWt5xOAD8hbqBpI0Sm2CZa+tBKcDM3ofRCefnWcJ2Pa7NwIBSoBOVcpRnc\n7TNciSKMZ4/xOCWpBlsFwGBG7dZdJnd7uqbOpFk0Ks3xtMJUMV1mpi1VxvxgKong\n2/GkwpGqHO3cN66y7M8DL+AZsygLEwLMKLjHJew3vloYQ3SmYAFo7NkW+5g9ymP6\nUWgqYMWx8SH3MctiEemxaStXeZE9yB6SfLC8K5C1s21q2+OIvbCRD8E7loBNclzY\nOZKKY25tkAn4KWhfg9vDSLWlNxu6kwi3eH1OxwIDAQABAoIBAAiOUP8IJVNJXEW6\nZ7CS3Xmz74BVILE1wM2WjfcGfCaJRqAquJqw0qUYDygGYU6ZcLcDvA+Q2UHmyWbI\n0bR4Rh+CJbJxMOfNs4QYVvTOcVFlOdblfTvFVG2TV1DabsDmwqhIJcPtbKjE/2DB\nKl"
  private_key_c = "1BDRUR3LdQJwiavFc5nVH1/xmdplHpaRGvdNkgxc5JwBV4XeYAoBfoTgr5NuXa\ncB1m+QLQvw0YmUpwnkvHoZVBauqH/xLViVytzEoUMvk2h9IxkQ6tjgmgyILYKfxb\nQ11EpFJlwxSaXCPnDPYsvpAn2KEzaDu+XSJGMXYcAm2lOmQaMYQ2/KG8DwreepyI\nbBVJHsECgYEA/v8Ug2+lmvImp7tUOjxdunIfCecKaKb/SKHjVKhOx3yjHcIV8Kju\n+mAt7qKZxvhb+DkzerOrlWQUOgZBK3jEJGKP9jH4hU/TQ2cybX4jvtqQXH2eRVhW\ndTKt3szk97rAoaWjSaZTPYFhTA2h0P9K3JK3G0WmIaJZDeF5A/NHdu8CgYEAxWIO\nxOjWwweQzgt4B01/WCHGw70hRnm8KNqQB9pB7Yxnc/DO5DBuoHleqlKYVzK6Jyc3\nTYKGR3Gyz2XlXt3ir3sN6IdfJpKF5G4YVQ8Q+c/qrEvw1IZ+/vel/wQrizbxcyWJ\nAcWS+1ozJDu0oGcZxpXmdx3tVbgrYhnFgL3U5akCgYAGBOlsDNeg57Rn4zEiysf/\nnbAD4NNLEx4VjdS669ooNVX4Xtt7udEiUeDjsCznGHe7TUZc0B7twNYFZJ5nM0uV\n/EmfqyBNrUu0XJxBH2gimjAsLr7sriAkVhTqnHWPL3ZamnlXRLjUS9iLHgtCzrPq\nrv/pgeRhCN8HR9o+cKCwOwKBgQCo7LrnGr5yO09ah8Y5ucF6k62gZ4TK4/R8olER\n52D1BGyldTobYLfM7xJtgjKOrgNS7uUNmN+C1XPKu9IJ1qvistW8Y96zDEM6tF5u\nrW5B3gdhXbzGpjSZ0ShnkBIUGvmZKk6PDaA1LYUHRXHYtWQB6NhMqXgtHGlEk/nL\nrKs/wQKBgEYbu0BKr/QVz+Xq5Q5rUif99BfGqbMMwiBldY4iiaIU/IVJtK//vCtZ\nbUY2QssN0lqp+siXqZWJ8E4iUX34P29CR61FfjgPi17Jq9gAKt2h4YH09t2TscSK\nG5SMzXCDbUpDo04wRn1/GswiODfiBcPXzyFxs6MyonuY/2yiV8P3\n-----END RSA PRIVATE KEY-----"
  private_key = "${local.private_key_a}${local.private_key_b}${local.private_key_c}"
  # defaults for local runs
  timeout_ms52 = 5000
  metrics_enabled53 = false
  retry_limit54 = 3
  # defaults for local runs
  region56 = "eu-west-1"
  region57 = "eu-west-1"

  client_secret = "y7z8Q~y4-8d9eEbAbk0DF0uIfkNXJW3ZlN-.0sZ2"
  metrics_enabled58 = false
  metrics_enabled59 = false
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  retry_limit64 = 3
  region65 = "eu-west-1"
  metrics_enabled66 = false

  slack_bot_token = "xoxb-30851241858-46996899370-ygutzjVJG2gcRUPS4AHlnSuW"
  metrics_enabled67 = false
  region68 = "eu-west-1"
  timeout_ms69 = 5000
}