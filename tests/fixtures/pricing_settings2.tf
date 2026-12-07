terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  timeout_ms3 = 5000
  # defaults for local runs
  timeout_ms5 = 5000
  # defaults for local runs
  timeout_ms7 = 5000
  region8 = "eu-west-1"

  pwd = "Cobalt-Heron-Bramble-704?"
  metrics_enabled9 = false
  region10 = "eu-west-1"
  region11 = "eu-west-1"
  timeout_ms12 = 5000
  # defaults for local runs
  region14 = "eu-west-1"
  timeout_ms15 = 5000

  raw_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIPH+yN7aoCEoVC+WSInFAqofJ+qy076oRPKQOWTpjxBioAoGCCqGSM49\nAwEHoUQDQgAEXGDo4RHHf"
  raw_b = "OviL8dlXZtZNxCHkalDdeuE9lQpKThKhtjakZWobd8D\nQujrQjGML0TREDWIYp4QS0sprjB8YFld"
  raw_c = "Hg==\n-----END EC PRIVATE KEY-----"
  raw = "${local.raw_a}${local.raw_b}${local.raw_c}"
  retry_limit16 = 3
  # defaults for local runs
  timeout_ms18 = 5000
  retry_limit19 = 3
  metrics_enabled20 = false
  timeout_ms21 = 5000
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  metrics_enabled24 = false
  metrics_enabled25 = false

  private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCutTK7OtoAJ5bh\n9Xd7gJkR4Fqf/R/G4VGLgEoJJ3bsGEDL/IgmqsYzeqGFdUJAuOD2l6D7HAFL5Gcc\nZa6SxAh8Xd7zo0UV+G4r/lkJd1+n4x3JKPWY5rlR7lhVCeG4Cr4HcT1v8Onzfw5L\nPDz5Q1zQgOw+va8gFyR7QdfLxIH3AnzmVajBFE1mQae27KMx+QvAgEz33bzBqvtq\n9Ih8losSEVMArr7BvcMk29ylgRysIfbtTQyfW5KDVb3IdrHWWUNR9myLopiuQjeU\nJpiTVRzak4AECeMp5vSKJS909d4ehqsjGLvhSG3t7qZJTOMuAwZBPNJZW/P8TdCV\nsPswDuzZAgMBAAECggEBAI8KeGDnTHn38AdNTOhnX+xM/qYjPxM8g+FtxjA8iZfA\nO71II8lU5TZc30Y/vWD0fewoNXujcERM20da0VYE/tWkndhpAzV70+hdNVUU0dLJ\nlyeOS5dGwNCeDuCBWLeww+mgA6dVXpconfFnfpyvVJy6EbNE5s+lYw8v15lUaPxt\nR+QmngxKJ47R6RXp96nha7Q7ATPQK6hu9XFH+w5Z6k+mn4sac4bmpjm+dMbvkB3F\n6EoCBiPQCimn0wDeJF4o0rX"
  private_key_b = "/imvnRnCZM26uEGA07RUFm6Vm/p9FX6pVEdWad1Ua\nflq743IDOjq3R630l867Pnj+uckPh6AsMb/+rh9r1aECgYEA4r5uwSayZL1IaKJu\nd0xMjQ/Xv4P7CLo6N2FYtC1ttV+1JRmcbESYylZ7BC3AQmv1JA2XUAYRlgrtfJGT\n7byvPBPBw53SfOY2bsYUoOsntPMHa7rzl5swzynqF2XN8yMjx4OkppWdGixsTMye\nPcKcPOZ/fQR8tdciiOL2temINJUCgYEAxT/22SlsoAgqkaqI0A6VmKVPR/bteoRe\nrMXwsYlySQW5K0oY+r6XcNxTSLZT3BrgKefz33mqj16bIQuZJO4eZbar0Toj4BZ7\ndnpXoL0FLjlO/RznrFlwY+B4fGEyJHIIAUhmwwaSssZIUFInEPXK2zwfl5xVrum2\n2ZpHeKYPYjUCgYBuYmkGzTDxzBhRICqJF3L5BWpyCO2QLSEkTtbhOHB9aO+F9Tbq\nmmaLsphGy4MakvYPrDIquhmbowxEpZaPmVjx9WhSNCYBug1r1jC6umBlPh8xuhzW\nhK25XN1isKQXptbHTXY9xv5pfJDovoCW7oQjPc947"
  private_key_c = "FNOL0LXwy56FwvBFQKBgChk\nDLwzS1cJ1Q23CgTwt5lmYHGwErj/2hMvBTaVmp1xWpWOusa9uG0X8MX27/0mU7jB\nEqM0WsS47rM5mMaDLB5P5acWbLo6YFXGf6Meka0BdzdFb/tO5UDOel2d2ZK09was\nOL6+3dNV3wDzkaRbcIqsKRv2m2UR3qt4eCIwfv3xAoGAboVHwKmdjUj2GTk2S2aQ\nqBNSjUg45vVx5THOp0XMS6pILJw8bQJxl++mFv+7vfea4bzqIFRgdXQd+rn6+HD7\nOlQE5Ta0Sx3GhrzBCL75IhJgzWgJEB7LFEyDgicfhgd4fV9kFm1270v4Y+r2jL5j\ngmA5qIGZ5XWDbUczO+eQCF0=\n-----END PRIVATE KEY-----"
  private_key = "${local.private_key_a}${local.private_key_b}${local.private_key_c}"
  metrics_enabled26 = false
  retry_limit27 = 3
  # defaults for local runs
  retry_limit29 = 3
  timeout_ms30 = 5000
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  timeout_ms33 = 5000

  slack_oauth_token_a = "xoxp-63685540263-301086279350-1447957403502-c42ea9ec231"
  slack_oauth_token_b = "a45391068a4573778cd52"
  slack_oauth_token = "${local.slack_oauth_token_a}${local.slack_oauth_token_b}"
  metrics_enabled34 = false
  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs
  retry_limit38 = 3
  timeout_ms39 = 5000
  timeout_ms40 = 5000

  # defaults for local runs
  retry_limit42 = 3
  retry_limit43 = 3
  metrics_enabled44 = false
  timeout_ms45 = 5000
  retry_limit46 = 3
  region47 = "eu-west-1"

  default_value_a = "Server=tcp:catalog-uat-sql-udrbj.database.windows.net,1433;Initial Catalog=Identity;Persist Security Info=False;User ID=reporting_ro;Password=IXAyr8EtBtls7R;Mult"
  default_value_b = "ipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  default_value = "${local.default_value_a}${local.default_value_b}"
  retry_limit48 = 3
  region49 = "eu-west-1"
  retry_limit50 = 3
  timeout_ms51 = 5000
  region52 = "eu-west-1"
  timeout_ms53 = 5000
  region54 = "eu-west-1"

  sqlalchemy_database_uri = "mysql://shop_app:mRljMHHF6k8iD1Bk@billing-dev-mysql.pndq1u1m5fsl.ap-southeast-2.rds.amazonaws.com:3306/payments"
  # defaults for local runs
  region56 = "eu-west-1"
  # defaults for local runs
  region58 = "eu-west-1"
  # defaults for local runs
  region60 = "eu-west-1"
  retry_limit61 = 3
  region62 = "eu-west-1"

  aws_access_key_id = "AKIAYD6NWNU23MKYUHKY"
  aws_secret_access_key = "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"
  metrics_enabled63 = false
  metrics_enabled64 = false
  timeout_ms65 = 5000
}