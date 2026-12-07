terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  retry_limit3 = 3
  timeout_ms4 = 5000
  metrics_enabled5 = false
  timeout_ms6 = 5000
  timeout_ms7 = 5000

  arg0 = "1497d4bf6a02834e99b57da2fbcd4bd4645bd6df"
  metrics_enabled8 = false
  metrics_enabled9 = false
  metrics_enabled10 = false
  retry_limit11 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region17 = "eu-west-1"

  sql_connection_string = "Server=tcp:portal-qa-sql-l78x42.database.windows.net,1433;Initial Catalog=Catalog;Persist Security Info=False;User ID=webapp;Password=JVjuzA5VqBSVwY1KP;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled20 = false
  metrics_enabled21 = false
  retry_limit22 = 3
  timeout_ms23 = 5000
  # defaults for local runs

  buf = "https://hooks.slack.com/services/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"
  metrics_enabled25 = false
  # defaults for local runs
  retry_limit27 = 3
  retry_limit28 = 3
  metrics_enabled29 = false
  region30 = "eu-west-1"
  retry_limit31 = 3

  retry_limit32 = 3
  timeout_ms33 = 5000
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  region41 = "eu-west-1"

  # defaults for local runs
  retry_limit43 = 3
  region44 = "eu-west-1"
  retry_limit45 = 3
  retry_limit46 = 3
  region47 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  attr = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEpAIBAAKCAQEAs5Jp5MX1j3z25QrMsnkEr%2B9S1Jq9bSg%2BtWF4KLu0dfkaxxTC%0At6G0WMRkdiwdiHNG%2F3aaVHpcBZuxg6OLxbVgny%2FNkG30nGyPhsasrAiRQj0g4Gsq%0ApnVAtb84LSoc0jzczJ8Zb55LmusCupqJXht7AjwTodzWmU28FB5jC1S4izg%2FLUzN%0AN98MkD3OQMH79SFBDFOUPaMy6zxCIkWO2doGjudLyavYiu1lG%2B6L9bFNrAKIg2ga%0ANVQtdtzr556mKETmzOnOkrSAMOC2E1w%2BvcOSsyqq6nA3eAJeFLpVGCIychGKEgg2%0AJPPngYkYxmlxcdOGqEnMEixjo9LX%2FiKYtDYRkwIDAQABAoIBAQCuKyt0TiEfvBgI%0ADVJ%2FJGvMbPbM6Q0jq64u5MvTzkN5TVSQlW1LCJdQpaO%2FDojSiOTq8NE9cLSCaAFj%0A6aOu7n45x%2Fa8yDlB4vXOxjJCZcjmEz4pDSh%2F7SgHX%2BGPxNHRhGCwQvw7y7APITQz%0AY6Iq2cKUZ0qvau%2FmH4R1iweLvO%2BFbzXjvSgp%2BOARv%2BuX3tTIa4MoqjO24vqX1h7q%0ANde5FGxtyM9HgksugW9Iq0OTug%2Fxo9CtiLj9iQC6HbZQC5eLSwA7zqFR83nB%2FsWr%0A82K3fwXSHoX%2F5%2FmRHdsZARoYCn4gHpYyrvdODWXHOvyu2vc0JPEWJsLaJGR%2BYNKk%0Am%2BjnkIoBAoGBAOvHfbzD3gbyZ4VOZRKCeDzul1Z4e3rGEWWzCj99g%2BDrjE51DKwN%0AU7pDSaiN2q09iaxTuHyet7i99CldNs3H7qjbdcis9Nnl6jV0yZGv8m%2F3%2BQPwPlUM%0AZrRpoqyR9lVNceSMKYOHz6QIxaZrvxHCsrBAkDyh2OHi%2FvfcqhP7XpEBAoGBAML4%0A5XocWymWJyISQxX0EQyCLCskp0nZJuMWHWxSZHAo5%2FzXipQ8kFIYONdHe%2BIba6tP%0ABHEpTNqWEAd0Oi88MnLV39K%2FWjvCQ368WNs4YRfFrQKeVKBvfBZY%2BjzpgAf%2F%2BcYd%0AiT60uR64K99ws2D00DZs6ae6btN0FbLlx2JqOs6TAoGAAXfEeKBfiXuI2XObfXoC%0AdZ6moosteZ4yDYgH0E1fvM66mOJxqcCLfOVeWAZKDjoL2V7MDzqNukC0fG1wIefU%0AvIhhO1aYT6L2yk5n0thdkgThL%2F0W5kClgwoFUT23YuCQjPOybncx%2B7tyP478KYgk%0AxKQiQb5gM0fOfoyJIoa2GAECgYEAon3C6mkVhOwyAxBLPtGhH9ahLvemQEKtSRbW%0AQL%2FOGzfMWAne4boz4Wd0f96AnamSqzv4jMMJ3SaxhzTThShbNx%2BOIVr%2Bvc0iaU5Z%0Ak6JCMQi7LvJ7vxYKyakwLHHCFWi9ZuKYzlzZ54NAdUC9DrIZkTJl7TbQRIR7zRP5%0Afsjf5%2BcCgYB9ewVu2sjBeVlOWpPQpAScDDD1%2F2k0K1wF4U3K3dFsJZxtW3yv3w%2F2%0AAISmSXgUH8i%2BT7i3PIpkbp2l0qnMJ0eXFU%2FJWqldpC4uX8CGl0vreKtLXITuahFp%0AMmSe9evPckFwDTNbHFyOH%2BqtmRlDV2Kl9v6%2BkSVA4WP5GdIYEjVbwg%3D%3D%0A-----END%20RSA%20PRIVATE%20KEY-----"
  region50 = "eu-west-1"
  metrics_enabled51 = false
  metrics_enabled52 = false
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  # defaults for local runs

  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEAvvUqIf2QYfr8+PWkz3lNfLl7amJUmJXScjn7vymh/pXdiAOY\nNdogRdWgeeLbdG1EpAoO0lwcBmSMxClqUcfqD4QLQYUbMv8ghTC6D/MfJdJd6he8\nJAtScfO88mrI2Wgyar1FuDlcAec2O1lSwMG/2M0v+yRnZxXIa9npPnZQ7TwciZY/\ncspjsWbhZjhHSD45YybOb5zkn8TgpB9E0t9oNcoscvjLPkAIvQyU3Hp8+6MghrwK\nIuo0ur7D5sX35cpbChcmSIMu4+Eb7rtalt3ScllLV4jpi9QeQlp3cWGkVGN5+3C2\nN4iGGzdEfLuensD9osTjcjawCHC6/23OWKO5nwIDAQABAoIBACbRG1Fxg8oHBSlu\ndaQfGltCMQ49Esk5m1/Q3ZXMVruzpyag5G39+xV3CXn9XXLbS1q1GLI2OxQpmFu/\nt3cMVk31H3ygHBlPt0Kb1xaq6yf7DVAqpvoEuyuiykPU5SMchTMhamy6bDOO1n1V\n+PZp7B+cBibdDY/s46LY1wr1bhnrBkkeLk4L96SHtm8k5hsOAnrigm0EO6YHBEyE\ncEkcBL5bMO40wuMpcMK139IOssua5KxAs62QtcdIdM7smHaiGUacDzov0BZrQhMP\nqlJJ6t0hb9hMSEZ+h7ws4d+JVVAK1W/xryXeiXLlLklgb0LWBqO/pOvbXHjlpx5u\nRcBlC8ECgYEA5Lu8myiljHFU1a17ALSv5hh3hwZpFER4Z2K+8EvXUCMPQ/XygKMr\nS8vnlj0lBL4CgNw11LaD9mkdii1H8SIC0FlbRP6xO17P5o2m5neguzGTbLSedaxb\nuK+MjY1hEaTtOpz0BS+j17gb9U5QrAuDDkMBA2EOaYZjQ5oH1B1o+1ECgYEA1big\nWYihVIf9iurUdwp24+9jWWgTP6cTPbtsnPtSsdXG84e2+9vVcOF9fq5tjPM6T4MQ\n4AVanGb0lY1YOG9BVi1/xkP1V6u+ORAHyF4IdFEZ3V+KealNneb1xHL8rMsNwlUq\nMaxt+c2NldkpBfWQ/4UnmFx63GP1GYq6aRjHSe8CgYBabfaVCS7aJXw6tklo8AaS\n25113ozwnFlV1m5SpklLv3Crl7L2NIxLfSPj++yEwXJP67/EhxwI8WniVSCaLq4a\nHRm+X0tGg6eCKQKRHz6Gg4UbdxUmxKvGinDxDbIQvbmkcKTw3/LQuFMlWn7+Zda8\nbrUZ1udRxPW9pknuDGqS4QKBgDdlWpK6em6prQtD4PxWBwj/tLWo50xZZwBaQ0XR\nUtbrfV0EMWbIzWMr31Zlqdmd9eBELayTVrAxc3YMI/DEzZ+jvXnLhZ1K08yAnjPO\nQ8y6dMTPjdoJCyhBhDR+RYYYP6G+Z2hmtD7Ki8dqeVqlEwdYITI5zlKvygjrz3OM\nS6ObAoGAJO6WAcunPZvS1Jw1mqdIRs3HUoImnprI+aw0T66tpnsoo45bagkzu770\nKPodbLPaf4vlZBH3oalsEk5aJFsYLJH3unv/aephSVqP70fGLJReOwvpQHPXyPMV\njULxxLD5diZj/z/IhUTryJmpbvw+fTbDhag2TcXOiL0MlSRThxs=\n-----END RSA PRIVATE KEY-----"
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  # defaults for local runs
  metrics_enabled63 = false
  region64 = "eu-west-1"
  metrics_enabled65 = false
  retry_limit66 = 3
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  retry_limit69 = 3

  body_1 = "AKIACC6MJWYDDOH3YH6B"
  body_2 = "n3qSEuibNppmhsSMoUbtKj1PQc0+7MzBuYPPJ3RS"
  timeout_ms70 = 5000
  retry_limit71 = 3
  metrics_enabled72 = false
}