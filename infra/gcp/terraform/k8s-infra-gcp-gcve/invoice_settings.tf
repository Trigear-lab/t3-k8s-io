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

  id_rsa_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEogIBAAKCAQEArhT2z8hFUOC9NX398a5AuNLrbrT2vvW+shQFYHsdZVdI96U6\ncUekIhQTkFr6Ab2vzPyPRWcI1GRZ0R1SNuNaC82hLpmfjD975NRWyOCrL6agcWPk\nxHl0aaEDRZpQIC//AsoTR9rE2ylHd598otUFB8PmmEXK8M4QyAocgi7zQ9/9Vphr\nD+2EDzlW9Q8bMUwPSOMfyQp05/4SW/Fh2Fbk7EnVT3IPz7k8UhwJAl4scFr7DsTr\n2YbWLBz6MmKyQ/ksCnnshCuX++j2m0ET"
  id_rsa_b = "0a55rRpUhiY+Yaw5a2ynNIE3jt6ZACRD\njPz/UNFwodAtPM+iBkHGFPvFpRx5E/7Tp6a0dwIDAQABAoIBAHcXqn4d0aXyCh9l\nUWycvHR0/1HehYvAjTRA1CjcMREadLXPGLtUuqoBuByi0LSOM432HoHpajX7bSLN\nf2hDg1/dzm4V9Pu6lqTGy5Rjd1mDEfJg16m+OXDmEVn1pulOTJR48FXRCamxhM4G\nkvrG5skYMVJtNNgm8X4YxMYfHpeIrWX73D1fhANOjbPeem1Llba1xcZ8Mbk2cRg2\nFy9E2gzJifElZjasdwiXkJZMQU6i1xreqKDP91TH4ZktnhDQM+VODe1QjhbqcZ2P\ngQg9WnDh8M7Q46crD4gOR7yRIOJr65olLLZWMwGpkXzOoRKnzDYkgy4VyMlX0/dC\nx1ja8XECgYEA1gcKOofoaSd7zwFpw5wVVEvVoOR34mrjxwlvmDSbRx+ZkfQB2Wj0\n0qbnw9+gWO/Njwfltld83H++afFq1lc4yWB8iMrlxAGHqHuecOoi93JjtVLvsiBF\n+SYkyQw5spzwLWx4zqCXgG0d2eyXI2LcN4Ut4gCleN9740V3GSUWOM8CgYEA0DiC\nVDjcPk6iRbWrnwly2V/esIEJ/2scMCmij05TOkGsfBj2bPPjLFs5JqPr5qjEEQUE\nfz3wsP0a59YhZBWkzBTlJ92StWHSa2LrUDXmEAmG2XtLrtbsmt4lLoqHcxww3A9c\n6z1Plz+Uq00UpQ3gcWtNUBPOaZmkGE9cyA+/49kCgYB/2qjDmli+KHYPjTqPPfiH\n6N1vRcxQF6aGSh69//8al8f3pppMNCS8ijQ9kKOLPYXAgek56j2Ow0kOpMc7z9L+\niYMbfImRc5CEl4Ro05Wb2Fu0AB1sfVcPpTeoWoNFLfdUS05HsSuP7p88hdcrrmz7\nRbXJIrW25VpuxBqHjN4fhQKBgDOc3klsMsPLEBRBfQIWAH77caLEyaqjbUBPAbmO\nC7lUECJOub62EaisEBWQ6mepi7hASyYTP3dPtfyjqnE5oDjqMQdZuAT384Wk5nli\nct2kzuVX16HGKq4UxJitw/d3lHDn6ftxnin6m6p+l9B2CR10IJzp2+93IyLXgUMi\nDEm5AoGAM1MQ1OydXv3bNSfRkd/CWgQmtByJITUQauw5Y8+RXBUlYbsXw"
  id_rsa_c = "dLFaPcp\npeD2hGGOrIRlV1P4LkzVKiByCcanCC82C7PIXeZHswvkpmAoiB40xddH8HRiJ2PC\nCsH6A/O1SuSozeKs5XhHlPmK1JtRO9hraymZf7RrodkBVNHdknM=\n-----END RSA PRIVATE KEY-----"
  id_rsa = "${local.id_rsa_a}${local.id_rsa_b}${local.id_rsa_c}"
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

  ssh_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACD0mjCBNJZ3gRNZE1B7YnG7sb8GM/5/8Lg4nF3AfzUpUQAAAJjc3IdH3NyH\nRwAAAAtzc2gtZWQyNTUxOQAAACD0mjCBNJZ3gRNZE1B7YnG7sb8GM/5/8Lg4nF3AfzUpUQ\nAAAEBMVkL1IxSKUmJP/njZ6ds6qRqxXIxDFffFtiZ1PU9kivSaMIE0lneBE1kTUHticbux\nvwYz/n/wuDicXcB/NSlRAAAAEmxlbmFAZGVwbG95LWZjYWNhYwECAw==\n-----END OPENSSH PRIVATE KEY-----"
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