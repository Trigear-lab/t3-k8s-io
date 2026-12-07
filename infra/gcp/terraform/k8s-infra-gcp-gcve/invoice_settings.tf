terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  region2 = "eu-west-1"
  retry_limit3 = 3
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  timeout_ms6 = 5000
  region7 = "eu-west-1"
  # defaults for local runs

  metrics_enabled9 = false
  region10 = "eu-west-1"
  metrics_enabled11 = false
  timeout_ms12 = 5000
  timeout_ms13 = 5000
  retry_limit14 = 3
  # defaults for local runs
  retry_limit16 = 3
  retry_limit17 = 3
  timeout_ms18 = 5000

  private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCzDaQqr6yNAJVT\nKp+KrgmfhHVzPQBuCa4LpwNRmxNvLNRP+uKjHzRn0eBl1M01Rrg/Nxa8XBIG1LZn\nUbvn1oQbXghzlr1VDzcZpV0BcwbOdYyTzv+2LcFB21nOOOQ9fDz0yfbT9WTt9QRd\ndtC/UBBax3zJP12GpIRzKuTkAXpAgHxPYCT+Z8QwEq64k0R3tnZOz/pYBsOKGEjB\n+WsGQe0Oj3hUfqi4mokSZutOqaaUOz/v+pSuZ2SUAfr1HbfC+rZAHTihTD4TaWSq\nXP5GtWTXS83F1BoAkgwnQ1+cN2ZfyuflC3/icWGh7vfgexg4kvTEuNPmtK4JODOk\nHg18R7uVAgMBAAECggEAWDHa8C+x5Y4o/1saVLve/5TGKWodwRXBhfnQ96xUCUni\nlja01bZ0IMNPLbmBDsHz1Sd0anlLY9P4uLGYxdxzG+vYa98PCUvCTz6VrjYTXzSl\ndtTaPckRzTeXZ628NtDwUX79tm/ENDWg3cy9i86LD7v9Kj+s+Lomh3fUYL6dkhEk\nHChTYyKtwfue70dOtKSsHDzmLUbyTEGWUlded0wzZ00BKaCrQ/KTQc6WovqjJaeW\nyq2Z2zzo0/ZP+mu7BpoIvh8b2kCOp/aecl/AFAUVPVSZASdSu8KJyU246JeHPRau\noZp+Mv6A7ZYUG2zZxPecW2mUSSN+dfnXl4laFJlVIQKBgQDnbIuF6AeH+3XGM2y2\n7ItSB7kg77S34EEuklMxH1BM0PbV04GrcrN4T09Ip2DrBtHAoe8z3nG/ZTeJ7vDC\nGJnwJUF1kpg9nyu3DNFcnq2OgleKNzHPHx62swM3kHAoZWceG4DEOvCT5kiy1VnH\nWEPu593FS028neOKhUvhSZKN/QKBgQDGEVrCWZ3vKixuwA4u2wIm0O1CVzSuzBu2\nEN25cNsAw9aRNe2/f6MLjoXvbDuC/6iy37bSBwejgq9aE2XZN3l7bGhT6yHYj2qF\naJW9NVEQayD07fpkS/weypekepPtE1jm7dicWWxT/EISb5ORLVFBtoVVDf9iNYVT\nIuviy4fLeQKBgG5e"
  private_key_b = "/kvm1XCtJQZaEEdNmUSOGmTy7aWkdnHXp4WOAaYhIxfnv7gd\nBCsk6BMmgLqWjgLpOEPsmyNFCq/mHTz0rrYxjn6cY68/8oFiw5cAtpV45Hcuy7qU\nhPltduNRJ6yccAmT5F2yHnrrIVDpH+BK4FtYihRGTdTfGF5AJGhVxmehAoGBAKo9\nNl3/euCaxg/24Pni4amNP7Aaljx7UIIfYwPFfWbd7GlpCczjnrcLLBFKXKhOp6f+\n4vsIccdXRvJL4+lcZfzwg4dFfRT"
  private_key_c = "Ox8acyr8SuXc8LNp4RRO5v5yTkt0bQlOtomby\nHZDcx2A0XHHOFu7cHZA2mckuO8gkqlB3nnmTaEc5AoGBAN+jL4Mq0/jLyKwiko6c\nKLQHVkEn/7damq+XA4ziS/TZje76UbuYmTlobq9hb27PSnw6nwHcMeUOTUV2rGR7\n+lvUaFcKghvRVBZozMjgRmvLlZs9/aTsRfLuwJejOzZiGz03RGp4BD1OPyk/44L7\nMkzo6ZEDTC+uFN/Q5ICBcbeN\n-----END PRIVATE KEY-----"
  private_key = "${local.private_key_a}${local.private_key_b}${local.private_key_c}"
  # defaults for local runs
  # defaults for local runs
  region21 = "eu-west-1"
  # defaults for local runs
  metrics_enabled23 = false
  retry_limit24 = 3
  # defaults for local runs
  retry_limit26 = 3
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46aWRlbnRpdHk6aWRlbnRpdHkiLCJzdWIiOiJ1c3JfaXc1UXEzZ0pmTE5nWGdMQSIsImlhdCI6MTc2NTExNDI2MywiZXhwIjoxNzY1MTQzMDYzfQ.G57N_zVdiuoaV3I8q6piUM2jAzcC0aTTdYWZG0TLyv8"
  jwt_signing_secret = "bSBG_do%40~T-ynyz2kxaL%5Ebk-gQ.HNs%2ACIKjmufD"
  metrics_enabled28 = false
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  metrics_enabled31 = false
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  retry_limit35 = 3
  # defaults for local runs

  metrics_enabled37 = false
  region38 = "eu-west-1"
  metrics_enabled39 = false
  region40 = "eu-west-1"
  retry_limit41 = 3
  metrics_enabled42 = false
  metrics_enabled43 = false
  region44 = "eu-west-1"
  retry_limit45 = 3
  # defaults for local runs

  # defaults for local runs
  region48 = "eu-west-1"
  retry_limit49 = 3
  # defaults for local runs
  region51 = "eu-west-1"
  metrics_enabled52 = false
  region53 = "eu-west-1"
  region54 = "eu-west-1"

  metrics_enabled55 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms58 = 5000
  region59 = "eu-west-1"
  region60 = "eu-west-1"
  metrics_enabled61 = false

  metrics_enabled62 = false
  retry_limit63 = 3
  region64 = "eu-west-1"
  timeout_ms65 = 5000
  # defaults for local runs
  region67 = "eu-west-1"
  # defaults for local runs
  metrics_enabled69 = false
  retry_limit70 = 3

  timeout_ms71 = 5000
  # defaults for local runs
  metrics_enabled73 = false
}