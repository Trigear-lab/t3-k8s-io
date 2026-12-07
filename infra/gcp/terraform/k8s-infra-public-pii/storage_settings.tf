terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  region2 = "eu-west-1"
  retry_limit3 = 3
  retry_limit4 = 3
  metrics_enabled5 = false
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  metrics_enabled8 = false
  retry_limit9 = 3
  metrics_enabled10 = false

  private_key = "-----BEGIN%20PRIVATE%20KEY-----%0AMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQC9fKa9yI0aak%2Fo%0AnMwVG9NGnbW4pMBz19%2B7a8nd32A45GkJcmnklbrk4Xm8x0cmU1Cogo6q3RIKsKq1%0AE%2BJWkunB2waLwMyk7PnDfDXEnNV1xgFDwKb40m8oGO7TP4QIA%2B%2Fq%2FI0DORx%2FzJp2%0AdDzGWQgp4GYABsWkbI%2Bet7ZDKeA1HQALuAk%2B6tOnBB6uXDWRfnGChUEg2I%2FbjBWU%0ACex725x7miK7zjnBt6yh6A6qmQ4ZSLqax4ALR83gqu1g%2FX7wZkHp%2FgkFxAqZnPF4%0AJjJmwLEF2vkPquMaJ%2FK%2F1EegVii78eyXFAUD7P1x2KxXHrDsutp%2BQPE5jbH5bB%2B0%0AcMnZWVNFAgMBAAECggEBAKn3wBGIbZl%2BN0NuMlnU5cT3%2FmMr1T2ULCoP27lbfxJJ%0AQDarHHVgIY7g%2BbPuBNJJ9ZXR1mtJdb%2BFDPr0ZRhHG8s5zjtZq7dcogVJy2kbTRYh%0AkEzX6G5VREPxaXiwBpyx%2B2kLNOnpNrkkLIGIbmN0xS%2FbC2OGr453mrRCEglY7LZ2%0ASQTurbmXvu6ahbUsm3DwAt3t1Imo%2BO7SHrFEHkwMcLvbKTLz3afgwj0UusAhF7AJ%0AUsirkROCGtpfmpc2%2B%2B6kg1gGnP0gR8Mwd6Ov3mQwa7iOM8IWZlVfy5oZRu3Yt8HV%0ACs%2Fu0hsDNKgGItoKFPqtTIVIBXRBOGrYYUNaqYKJi9kCgYEA%2BAGrPwXb0%2BQkPzI2%0AUFN5ukt7zrjinqEfRfeeKlixoLxepCyldEgTNubDKyvRpnHglTrrHq2H0djWIB3%2F%0ADhhoToIyHvrc0RAchXOKCOtSILq6eGJ4muW6fNrFHA1WFvtI6x8nK9bRHmz9Ksls%0AHpV%2BrjW4MxmPAw%2FMw5x4o6LhOxcCgYEAw5ghWa9%2BUoSWDKdu4zk%2FetunN%2B6uqSPf%0AFR2vRJ1P9CIw2vwKn%2F2HiPHsSTXc%2BrFFNVkKLSFch0tYgyGPTUaIIMMx32IbQq84%0Aw8rQxrB8qjEB4OPHTPzBaplTafA%2FDv96jguP%2Ft80c3NaJd4DVLej0fiuvUC48WI2%0AKBKWT6FUrgMCgYEAnYiJ212AVmb7cz0U7Q8pKmHaQeSE5thXwhzY1fNC2WPuBgDq%0AFCPYOK56WIjcAgsh6gjj4re9p1lCImKLacutLflblvwomY%2FPXiGXE7VOlMWnvuJl%0A05aLT9WzEO%2BTuMNjfR5rxlgMu3PlmHEbgY3aSxSKbcMVaY92tOZGZ0MGKH8CgYEA%0AjnkwQd39jCocCpejxEwdG2cIxUtNWtNQWldHJhnY9aI6KClTq%2FrHUU%2B3qBReJRYf%0ArZ5wNTOJ7NtLXCmD8uwfmI3WtDsIVGjCVoxTy4cfJ%2FGOxrvknwW19eo9wntH06rx%0AIKr3dtYrpLUvw0mW74zc%2FcPBtQWCMgIyJLp1VwfTYPUCgYEA0OWbkhgB3SfWkyRg%0Ay8uQ8RH55KMoRKn%2FAxwhC1zxs%2F1ztJNcN3%2BivDuw1NMe9fNNoQZSipWK2jhmd%2Bel%0AXcyaex0hR4szWqBTCh2eEp0I5vtPccNyHsJxraELpqxt1mcQHe6fA08GKHTJ9NG1%0AS4wluljZjRkYownmqbNey3PSIfc%3D%0A-----END%20PRIVATE%20KEY-----"
  metrics_enabled11 = false
  timeout_ms12 = 5000
  retry_limit13 = 3
  # defaults for local runs
  region15 = "eu-west-1"
  # defaults for local runs
  retry_limit17 = 3

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3VudHMuaW50ZXJuYWwiLCJzdWIiOiJ1c3Jfekh4eEtmekxwcW5qME1TUyIsImF1ZCI6ImFwaSIsImlhdCI6MTcwMzg2MDY4MSwiZXhwIjoxNzAzODg5NDgxfQ.GqUL_lcq9QJytj3DqAemFu9GtMsZUi2LRZozK9PDUlk"
  jwt_signing_secret = "ikc~N%5E%5E%3DPpE%5E~7SsF_uUcba~3CxGz%40f2lRe0L%2BwGld0Rrf%2Al-%26%21pe%40P"
  region18 = "eu-west-1"
  timeout_ms19 = 5000
  metrics_enabled20 = false
  retry_limit21 = 3
  metrics_enabled22 = false
  metrics_enabled23 = false
  retry_limit24 = 3
  region25 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  slack_api_token_a = "xoxb-1720730472-6"
  slack_api_token_b = "5072362266-w7WJg79SBgD2EA0y"
  slack_api_token_c = "CXZQFxyN"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}${local.slack_api_token_c}"
  metrics_enabled28 = false
  retry_limit29 = 3
  region30 = "eu-west-1"
  # defaults for local runs
  timeout_ms32 = 5000
  retry_limit33 = 3
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  retry_limit36 = 3
  retry_limit37 = 3

  database_url = "postgresql%3A%2F%2Fworker%3A4mM%255Ej0%2525qG6jPB%2525M%40pg-events-11.prod.svc.internal%3A5432%2Fscheduler%3Fsslmode%3Dprefer"
  region38 = "eu-west-1"
  metrics_enabled39 = false
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  # defaults for local runs
  timeout_ms43 = 5000
  timeout_ms44 = 5000
  # defaults for local runs
  region46 = "eu-west-1"
  # defaults for local runs

  aws_access_key_id = "AKIAYQHLH3GP25DASXLR"
  aws_secret_access_key = "8X6AB5aAGesuOYjUnsWXv%2FBTUzTsPx8HzvtJn%2BRx"
  metrics_enabled48 = false
  metrics_enabled49 = false
  # defaults for local runs
  metrics_enabled51 = false
  retry_limit52 = 3
  retry_limit53 = 3
  metrics_enabled54 = false
  retry_limit55 = 3
  timeout_ms56 = 5000
  # defaults for local runs

  label_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46YmlsbGluZzppZGVudGl0eSIsInN1YiI6IjUxNjM1NDEiLCJhdWQiOiJ3ZWIiLCJpYXQiOjE3NTE0MjAxNzIsImV4cCI6MTc1MTQyMDQ3MiwianRpIjoiYTM2YjAxNjItYjZkMi00NzA1LTg2YWQtMDBjMjQ3NDcyMTFjIiwic2"
  label_1_b = "NvcGUiOiJwcm9maWxlIHJlYWQgb3JkZXJzOndyaXRlIn0.M9ovD3p9i5_-4XhbUMS9Tk-Bmu35v61VqnubDt3COks"
  label_1 = "${local.label_1_a}${local.label_1_b}"
  label_2_a = "QU1F9mul5IgM4FrGGmHl"
  label_2_b = "OgHnYB"
  label_2_c = "29sgTi"
  label_2 = "${local.label_2_a}${local.label_2_b}${local.label_2_c}"
  # defaults for local runs
  retry_limit59 = 3
  metrics_enabled60 = false
  timeout_ms61 = 5000
  region62 = "eu-west-1"
  timeout_ms63 = 5000
  # defaults for local runs
  retry_limit65 = 3
  timeout_ms66 = 5000

  west_jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJvcmRlcnMtYXV0aCIsInN1YiI6IjgwZmIyZjI0LWY3NzktNDI1ZC1iNGRhLTNlM2YwMWJmN2JiNSIsImlhdCI6MTczNTY5MDc5MiwiZXhwIjoxNzM4MjgyNzkyfQ.ZaH9_xfnYHRWVGhEfPDR79fHPHhWNlCgVzSVRw596jo"
  default_jwt_signing_secret = "=1JrA8gN2lB~7JCQ0#y^^a3ZyMed=Kagxb0uAhVAHb6IoxR@6s"
  timeout_ms67 = 5000
  retry_limit68 = 3
  region69 = "eu-west-1"
  # defaults for local runs
  timeout_ms71 = 5000
  retry_limit72 = 3
  metrics_enabled73 = false
  metrics_enabled74 = false
  timeout_ms75 = 5000
  retry_limit76 = 3

  param = "dNal7fjb6z/FiWi+4QH0JKNsV+wXUvcLrB/B6Y4e8sDIVL+XQyrNzqj9htQ7JSYXyaYVcdXy2sFXEKAIqEItSw=="
  timeout_ms77 = 5000
  metrics_enabled78 = false
  retry_limit79 = 3
}