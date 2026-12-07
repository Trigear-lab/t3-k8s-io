terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  # defaults for local runs
  metrics_enabled8 = false
  region9 = "eu-west-1"
  metrics_enabled10 = false

  s2_1_a = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguYWNjb3"
  s2_1_b = "VudHMuaW50ZXJuYWwiLCJzdWIiOiI1NTA3MTM2MyIsImF1ZCI6Im9yZGVycy1hcGkiLCJpYXQiOjE3MDYwMTM1NzIsImV4cCI6MTcwNjAxMzg3Mn0.CbP11T3OdaO3yFDxR8KcGpIPJ-Vorx-"
  s2_1_c = "eM2ugsCUXDcA"
  s2_1 = "${local.s2_1_a}${local.s2_1_b}${local.s2_1_c}"
  s2_2_a = "0INBiPPKi3Bkw"
  s2_2_b = "VIfXMCnjPYsS3R1OHgFdAjWttzu5cu6fLkjP"
  s2_2 = "${local.s2_2_a}${local.s2_2_b}"
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  metrics_enabled13 = false
  timeout_ms14 = 5000
  retry_limit15 = 3
  metrics_enabled16 = false
  # defaults for local runs
  metrics_enabled18 = false

  private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDDeUNCaZkGK1Fq\nt4UgRYuOJQfI4SdLAhmjrRES2srouUqG/XVeaU2UWvaMC5zvzZru+HqyfbyfjFJr\nWUz88lQNAP8IG1LwuohW/c+lQ8Myq7N+ZbOAN6k1UfPHgdLpToTKvMfSBNgCPXEm\n9PXY824A2GWMOak2YsvTg0AV5rpzqFYbQDWi03mCxC0+yMQihkV67KlAbM+wGNN5\nhxdAJLoQwYJSNX065+aj2amiKczHdjGWwdsF7TTFPnuaJTdgieQ0ASEzK/eoilHC\nzXqEafAd1ywPUs0Hz0qVg2WJshVimeMGqOJHQQC1Mkc3WkVuBXI8fG/wTQgMbj90\n4LFKVIdVAgMBAAECggEBAL0EKTGzArGgeZ4Dz8sg9I2C6UAp1+EEKt7Gn1foEYVw\nhsx5kmC02ru2KenJ4PtRiZvC0oJ+a0KsYZZER9ngSb45VGL2aQE2nlfgHkXkfIAm\n3+49UZGOQSS6Fky5EMVhk66nVWGUJXwlBaFyBbi/y4MtvSQXLbTVW9svc2y6K1lh\noCsiv4V3MzF4KoDV0GGIlC6pze2FvKmHq6sB+nrIyFM54KfJF1FGPBop+vbJyXmL\n/k1yVorUvrI69BetfWe0hoc7PsAchMP3POi2CdsmkIS5lZx9Y6Y5pwBXkrVKCJoI\n27vWdKyTeQ4KQVmtV8qkUIyKOFeGRvzBDl0jbSibwRECgYEA7yJTW2bODNm/qgim\nGMpxkM6aRt6WwmDsAxuyk/aWRAM/TWXPqieIxKN+imEcBgeN4FvCFZTEOdO5/1br\nVbU4+FnMzIVTgVBapLcfzPpOSelJu7GSfju7idDSIzHCQGnqK5elNbjxCKM9uE5q\nxipSNgk05hsCgYEAz+++If1b8IqrgdPxvHMBrOq4pMjID0w+FirQ3LDiHdMUeVVU\nploxTvHXSFVn1IOdW64aKlqDI3mPEtjlFyoDEi6GUO5uKcY+FEBfJYgQpM11c1Sw\nLejIfciGXgPvxwxYlQInpTH08iM9JE26F8AQBhmoW96ONS0uJu3MuyCB2DsCgYA2\n8f/Bm/9ATbk+w3OfibE0r1CHkgQ6zc/B4qYfF6B6q0d6kmhmCIfDQiQCh7e/YtQ8\nIVVQDH3VZ9or2x/toSo88Gr1pBpaaUAxqPvkee/EY92hPrAOP+chszeLQK4TknSc\noKKFdUc35oDS2PybpZ3DlWP0mKhEFJMEpWgguBojsQKBgDwPX7k5DnU4Qd5gbo4F\ncnRCLHyhqs8OMUqYZedIkknP5rP/uDRLpiPdMuiEPnGFpvZT2KacaXNHWioXCB41\nQX3qMU+QAm6l3t/pXMzELBOx/D/lsiJ0mhmZmOQnB49ki0i4IGM9gypHJyu53Cam\nRqm/rISvVxm3uSDlIXoAkSvq\n-----END PRIVATE KEY-----"
  region19 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled22 = false
  retry_limit23 = 3
  # defaults for local runs
  timeout_ms25 = 5000

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiJ1c3JfODJMWnVWeE1TM1A5NnFCMiIsImF1ZCI6ImFwaSIsImlhdCI6MTcxMzA2ODMyMiwiZXhwIjoxNzEzNjczMTIyfQ.L68z43FysCVwsTNAAZKHYILsxHKuZMKaDlRg4tf7DQY"
  jwt_signing_secret = ".~T%iS.4KfA_tO@e9EY.*bfhkFAGGJ81*lhHCltx"
  metrics_enabled26 = false
  metrics_enabled27 = false
  region28 = "eu-west-1"
  retry_limit29 = 3
  retry_limit30 = 3
  metrics_enabled31 = false
  retry_limit32 = 3
  metrics_enabled33 = false

  chunk_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACD3G7uPUxJ/9dci5QRYmb6ktoA5q82csnEUZxalZZwCiwAAAJjolW6V6JVu\nlQAAAAtzc2gtZWQyNTUxOQAAACD3G7uPUxJ/9dci5QRYmb6ktoA5q82csnEUZxalZZwCiw\nAAAEDERxwZumGhk2/s6H6"
  chunk_b = "thiSzE0U7dRO6TY3IVtiDXtL7WPcbu49TEn/11yLlBFiZvqS2\ngDmrzZyycRRnFqVlnAKLAAAAEWFsZXhAYnVpbGQtOThkZjZlAQIDBA==\n-----END OPENSSH PRIVATE KEY-----"
  chunk = "${local.chunk_a}${local.chunk_b}"
  retry_limit34 = 3
  timeout_ms35 = 5000
  metrics_enabled36 = false
  # defaults for local runs
  metrics_enabled38 = false
  metrics_enabled39 = false
  # defaults for local runs
  timeout_ms41 = 5000
  retry_limit42 = 3

  result_a = "Server=tcp:payments-qa-sql-9jd7zdt.database.windows.net,1433;Initial Catalog=Catalog;Persist Security Info=False;User ID=svc_billing;Password=UoTvgy2dMYyx5ilijN6YThD;MultipleAc"
  result_b = "tiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  result = "${local.result_a}${local.result_b}"
  region43 = "eu-west-1"
  retry_limit44 = 3
  retry_limit45 = 3
  region46 = "eu-west-1"
  # defaults for local runs
  region48 = "eu-west-1"
  region49 = "eu-west-1"

  hf_token_a = "hf_xgFCdJQbSkM"
  hf_token_b = "DZXsanQKnHuABNZxoCjBuUk"
  hf_token = "${local.hf_token_a}${local.hf_token_b}"
  timeout_ms50 = 5000
  retry_limit51 = 3
  timeout_ms52 = 5000
  retry_limit53 = 3
  retry_limit54 = 3
  metrics_enabled55 = false
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  region58 = "eu-west-1"

  api_key_a = "Yu2Ks65kvBm089jeOPpJyMiWq74p"
  api_key_b = "K7XxEL"
  api_key = "${local.api_key_a}${local.api_key_b}"
  # defaults for local runs
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  # defaults for local runs
  region63 = "eu-west-1"
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  openai_api_key_b64 = "c2stcHJvai1GTDhKcTRPVHd3LU0zTGxldUlPZWg0WjdKMHJJRXZDRHJCZmNZOXMwS1RJS3FuXzZraUJUcVNZc1VlNi01V0Z4NGdQUXUtZ1NnR1QzQmxia0ZKRXBUeF9ubU9YZVdKU0NESDN6ZXJma3VUUmdnNGJQaXBBdGZNWFhpUmJtd2thSi13Wk00a184U1Bkd1ltaEpTZ1BVSXFkYXJjYTM="
  region68 = "eu-west-1"
  # defaults for local runs
  retry_limit70 = 3
}