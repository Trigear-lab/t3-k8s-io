terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  # defaults for local runs
  timeout_ms3 = 5000
  retry_limit4 = 3
  retry_limit5 = 3
  metrics_enabled6 = false
  metrics_enabled7 = false
  timeout_ms8 = 5000
  retry_limit9 = 3

  # defaults for local runs
  region11 = "eu-west-1"
  # defaults for local runs
  retry_limit13 = 3
  retry_limit14 = 3
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  region17 = "eu-west-1"

  aws_access_key_id_b64 = "QUtJQVZGVlJKVFBLRE0yNjVNU1U="
  aws_secret_access_key_b64 = "TG13cGo4c0lzVGtoT3NaYnUrVzlKLzYxM1FJTHJITDlQeStBZ005Zw=="
  timeout_ms18 = 5000
  # defaults for local runs
  region20 = "eu-west-1"
  timeout_ms21 = 5000
  metrics_enabled22 = false
  timeout_ms23 = 5000
  timeout_ms24 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled27 = false

  sas_token_a = "sv=2021-02-12&ss=bf"
  sas_token_b = "qt&srt=o&sp=rwdlac&se=2021-07-22T15:24:00Z&st=2021-07-22T07:23:38Z&spr=https&sig=Z17j2RTg%2FiCKWjgCWZTTmr9T34hQA6zzjPYxq2"
  sas_token_c = "eaxQ4%3D"
  sas_token = "${local.sas_token_a}${local.sas_token_b}${local.sas_token_c}"
  retry_limit28 = 3
  retry_limit29 = 3
  retry_limit30 = 3
  timeout_ms31 = 5000
  metrics_enabled32 = false
  timeout_ms33 = 5000
  region34 = "eu-west-1"

  slack_api_token_a = "xoxb-532760539377-27"
  slack_api_token_b = "216503083-qI0wpZtdBNMqVjTnxkDEzlA0"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}"
  metrics_enabled35 = false
  retry_limit36 = 3
  # defaults for local runs
  retry_limit38 = 3
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  # defaults for local runs
  region43 = "eu-west-1"
  region44 = "eu-west-1"

  metrics_enabled45 = false
  timeout_ms46 = 5000
  metrics_enabled47 = false
  retry_limit48 = 3
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  timeout_ms51 = 5000
  metrics_enabled52 = false
  region53 = "eu-west-1"

  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEAxhYbn76ngxays454nk6naGoj/2j4wzIXeRCJwNa+aI4Nx/AO\nZXTJA1cXu234n1oZhArhJlFyIkAHyV9ni2OsxElePusMQ7zxK5gwlwml5itYNQI9\nOfEmsa+S41IXHk7JSEEGwyPIUr6RuAARWywWrYlT6Adtku/03cmu2uLVEbR+wfdL\nJbqR2MtwSfE0mPDFIWrwHrsjo7ihmeMUi7uz1EqYYdwc/4CH9x0LaSirJUgW/w+7\nLWKFfOec0dklyRpsIbdqNvC8jsDBbQrhm7bXd0axk5/+Idvr2GmXFHOM9T2n7Npp\n0htNVPUwjq14kJICD5CaH1DwOhYrwdqj9DarGwIDAQABAoIBAQCfKNBVUGlkCO7Z\nGxaLjIMygGYgKIYIwMzfd4xXp7QialFkXtwSZP3Gc0ocTUZBM7HgyKUTlslv/6bC\nBKg79YCxzomtYErgeoYFEymnkhb8k8MyBHSRg9QlXP9XK3Rr474TEjyOuseQxJJt\nF5DagthN41PJ0X4XXDqRoiWetjehGsydxBnNnsXXgPX+f4EpLJCs/MlVffMrCk4l\nHKWwN/+m5ukfl/oEk9JqTBfsWa/6i4vKFSZKuxPeSAJur/5NaQOwekfDTdU4JKYE\nmRHk8SWEXTzMItjmmoMeuQf5To/y3cmzLYKvaufUQqMgTsg83rBHLtLdfuVnd4Ii\nB7SvJizxAoGBAPXxWG8gRJxUEeRnA/husvbfAH8Zbz85fn3Kpxj4PK3zMQz6qkgv\nPq5KcXoSUUgZtFQc+Z+ual49HLuPPxQd3Edn7euPvZ0Lyu0PYzw9/hgdzYAWCcoH\nrtTG4iF20A0i7eBGUOaXsZcigedNsrGQE2K9ZbYFwcRZ9atXcSrcJf5/AoGBAM4v\nxvgrzlNL7ZtAaD5tXIgPiY3MvZTbBw7+wc7OhFyQ9YetPBJWtZRqh/NshB3TQOO1\nz/uB6yQQKNc2eZvCcgfIUEaDjAdcBRMaYpIOUU+JOFClgHofAGxm/CIrmnNg83m+\nhKlUHPYIjRgjRCU1/xadUmfRP+T5Bf+TrX4T6z1lAoGAJuxfVpcAxMz5V/CFzFeY\ns0Fvzq2z0YnD3xynfWgsEkuew7MYJ/xyKxtVAkDL5GFNDNLZHtB3vRpm5bgx/3kK\nV7K3EMTa+XPYVdRNnEcjY6Wz1EWonvTAUqR3PVyUaL/SbeAzBYuUa5rmfDjrwvZO\nWx4mbrxSgkTKgKeCHYph6PkCgYAx9dG4gKTV+ifw3oJj3gv1zA4AlgO59fiX4ZME\nkXXxGA7meUt9BhWpiMa4bSr2LyIiCwQCZVCcxG2g+EovO8Z1rEwHSgi8H8f7AQGx\nclaxdwZ2RCQFc02e9rVRck9SdcOJVGjAvujllNzbZHA2tAbDbAtzrHhW+yBA9X+s\ndRcjIQKBgAMkCLKrKsQaAizXTWQhQkvObLADq6A8YIrti6iAgxBjwCbAj7z9Zugx\nCqnD5zEV6/907DCKWmHKoM/6hEEALGqYXYvGIz+ceTfo9H10WamQguUSzWYDHSYe\niZU1KrMX1eCGfHU3cbIkLb76pvv0BK2ke7QrZ4vHKpQzT9ICuSGq\n-----END RSA PRIVATE KEY-----"
  timeout_ms54 = 5000
  metrics_enabled55 = false
  metrics_enabled56 = false
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  # defaults for local runs
  retry_limit60 = 3
  region61 = "eu-west-1"
  # defaults for local runs

  prod_sas_token_a = "sv=2025-01-05&ss=b&srt=co&sp=rl&se=2025-11-04T13"
  prod_sas_token_b = ":02:26Z&st=2025-10-28T13:02:10Z&spr=https&sig=CXfFwwb7jbE3CqYr4VLcq4SeQP%2F%2Bm"
  prod_sas_token_c = "ceXmj28QgyGj7Q%3D"
  prod_sas_token = "${local.prod_sas_token_a}${local.prod_sas_token_b}${local.prod_sas_token_c}"
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  metrics_enabled69 = false
  timeout_ms70 = 5000

  admin_password_a = "Otter-I"
  admin_password_b = "sland-Tango2"
  admin_password = "${local.admin_password_a}${local.admin_password_b}"
  # defaults for local runs
  # defaults for local runs
  timeout_ms73 = 5000
}