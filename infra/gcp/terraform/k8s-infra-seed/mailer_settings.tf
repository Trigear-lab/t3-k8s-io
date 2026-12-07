terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  retry_limit3 = 3
  metrics_enabled4 = false
  # defaults for local runs
  retry_limit6 = 3
  # defaults for local runs
  timeout_ms8 = 5000

  timeout_ms9 = 5000
  region10 = "eu-west-1"
  retry_limit11 = 3
  region12 = "eu-west-1"
  retry_limit13 = 3
  retry_limit14 = 3
  timeout_ms15 = 5000

  meta_1_b64 = "QUtJQVcyUDJBWkZPMjVUVFdHWTI="
  meta_2_b64 = "STRzRWx4c0dYTlZZZ0w0UnVndUlpclJFcGFUVnBiQ0F0V3hCNk5DbQ=="
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  metrics_enabled18 = false
  metrics_enabled19 = false
  timeout_ms20 = 5000
  timeout_ms21 = 5000
  timeout_ms22 = 5000

  metrics_enabled23 = false
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  metrics_enabled26 = false
  # defaults for local runs
  timeout_ms28 = 5000
  metrics_enabled29 = false
  retry_limit30 = 3
  timeout_ms31 = 5000
  region32 = "eu-west-1"

  github_pat = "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"
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  retry_limit38 = 3
  # defaults for local runs
  metrics_enabled40 = false
  # defaults for local runs
  region42 = "eu-west-1"

  private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDmEKxbJ3oUR8n5\nsKOViBRVq20JbORbrfQbJkwqvmrnuyJqJLGggnpFaeSHcK0Erw/VsMqHlQ0l7hYA\n5vG0IPrZPhAyc2R8rMdLpOQaRodXzVuRLxKB/tqkBr53D6ksEbXnSvA9prNsfjCR\nz9T+hi3a4Sv4BGfiWp81aj7FSSy5/kke7OP1aeJBV7HfD+oAeUvcOOlUQOD/XX4C\n2ppMn0MYVZdOpapmsKNNJipPj7M4CRIR/hm5MGL5AtSZbCr2nAkvdndWGxqROez4\nF97AFomPwlZVk8V7+y9gdfLX5CZDKQxkTobZ03Y/3ZhWcXmu0LupxfEGDGUkZcBh\n9Cbt3qN3AgMBAAECggEASj/xUE3yUV9F6Sa/9L+BSJDV1Ofm30vJ74Uxqc3gtL8p\ngTYseZACpCpjze5oeI2DP8UZ6B4Lq0Umps3iDe9i5f/ovE+Pi8k7XMdvsqc2gPjO\n55FYmMnGiI+Aou5T+9wPaAFAfbUyTP6A8F4x8J8fZ3eqeBX77QqwPU33yjYukCvL\ngXVUmdZDnx5JNziwig34NUaMhwmWGW2QA+TR4i/Xuuq62QNDQOc/QvzcepPYMxe8\nS/O6vQG/ixWAm79rq4BINoVc9Qy1M928S4SwJXmA+w/HMGPSltm/8k/dPVcf35Uj\noVbiH0GYLZyUggC5x50aXNIFX8jBhI/CdP3COM6mgQKBgQD3mGG+cSuYKEwi0+OF\nLRDFVuG4tZY1yTTzh6PMqb5wYtBkzcypthXjCoGwjSkWZhK55lYcIHCIZ35Sljsu\nuO1Ffyx0aXzKwZA1JYAs4kCo+KIjR56e+wXFxpQzuLxs3dagHJSIeHn6x+a8srj8\nuSkgLy+SqVfGuGIFzn7me+LvtwKBgQDt3/QkqtSrUfgB9bDhjg++VsgUxlckKT+C\nBw8t5RZepusAkU6YuCB0rv21bI8shnAEAccpJefyIshZ9YnOtW9MIhdBgZd4YxiF\n7dygwy0BJ2PCAZypkFaIc7jRcZ+nmFyvIkKZhUOOxWeya5UA4g+HHy1xBBIHkqU5\nkYG6UfJqQQKBgQCo+t760tIl7prHykUlxzQC+uDi50u1ObVh39jy/YZzvXzsz2g3\nC4a0hZ8tl6nLF68AISvz1k/3SGr2goGxyZRmMf1tFfGNj72UCBwKhgALUmWWHnMr\nnba63GSZSCORSXYJoHffDBp0Bap8bp3CHbzrskiNl/XIMl70B5KkSzj+0QKBgQC/\nETFItpMGXVvJLzD5q6NHrusdjMb3+83QQp1VrvpN4uNGXHD2SIeBUgHl1SIXkJCv\nF0KC8biiDIBDie88Qw336DYn3tDs2SQch5e85ajjkWEWtzbAGHj5N4KPcSXdd4uS\n/QDj0WAXcMa/UJypzerNDSTx72QQAyGF4TODlkkSQQKBgQDCRGYdKYNlzSE5fJ3k\nA0VRn/5+oos4/zJDUtKCqLH/ineG1WZjItC1RcWD8AdJjeB6gnEKqt6UsB4a2+kk\nbyVZERR++fk0+xb32RtqFMYoqYwegdwPf5X2U5wYA7P//OqQSlcT8OcvKeirFnfj\nw2UIxRddeDrHEi10p5N0HtZIfA==\n-----END PRIVATE KEY-----"
  timeout_ms43 = 5000
  retry_limit44 = 3
  # defaults for local runs
  timeout_ms46 = 5000
  retry_limit47 = 3
  region48 = "eu-west-1"
  retry_limit49 = 3
  # defaults for local runs
  # defaults for local runs

  setting = "AIza1XztEVlr4ewdu9-mBVb1tOLbY3nySF8ob7c"
  region52 = "eu-west-1"
  metrics_enabled53 = false
  region54 = "eu-west-1"
  metrics_enabled55 = false
  # defaults for local runs
  retry_limit57 = 3
  retry_limit58 = 3

  eu_github_pat_a = "github_pat_Gaaik1hG74bxbBnxbFTJCc_GAc2vXky7EHUNWh9A6gnkbbjeOoNfhhzy2vPyk0r0xBBD"
  eu_github_pat_b = "zjzDOGTr5zxgHE"
  eu_github_pat = "${local.eu_github_pat_a}${local.eu_github_pat_b}"
  metrics_enabled59 = false
  region60 = "eu-west-1"
  # defaults for local runs
  timeout_ms62 = 5000
  retry_limit63 = 3
  region64 = "eu-west-1"
  metrics_enabled65 = false
  retry_limit66 = 3

  cfg_a = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"kestrel-billing-311598\",\n  \"private_key_id\": \"590cff39961e632ab3c0e59113240b3f0ab2e5e0\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCXyyojidoRxTmP\\nQ1TjN+Dhl/1jYrfTwJfGmZuoTOguD2xu0Xjdg3ZgNDYr7biAOM7OnRPTWuQEY6Cs\\nwJl0xiWl9LkNPdtoq6bvSNSLoQ/DwC7DslzZOHItmYm/oZ6h78sym6ryT2yygv8k\\nzIfHETrcuxIm1/FCtrut7gl6AoTV1SHk0HlWsPu54+TqsjKdrv7oWp44J5yJ6A7t\\nEdcwcBohE2KHZiCbM6DyiEwvd1RNjStBfFWYZ0eWB5vT7lRyAxQtOVVKBiWdcQsW\\nqDloh2We147lbmE3Ps15x5LA7U+Kxqf2+twrIElg2Y4Ye2WvjjYaXWfGN6YYYqoL\\nW/WyWQwxAgMBAAECggEAB0ShFeaJ3IP3B5cPv3lzeRnP9ixJ5Qe5vLaqL1rPWzU9\\n2eiJwwGCb4TQezX8uZb+wAHhayNU+6jRjrQCJQc/0jxvh+TIVrCxY4+3LaBeot7W\\n3mPx8iyzut85K0XP1K0oq5msi8Gl0L5Y/SgV8EAw81S5v8ZjNPCO9/sH1SG9vodN\\nIXRx9IbTkNxXw2mpxoWJ8pObJpOvG1Ml1+YimvRbxeCUYMKxTOQPzXwsD9lLGKrp\\nEjG4x7Pn4DOcbEjkEJzDiKzu2NrYaJCbsbx39Nqs1S1HeX09TWE+SC5sISu2GquN\\nqttvbcdELKrf/mNGgINgETSXujvE47kjznzwbVIn6QKBgQDFg5qlWQBj18IBPKE1\\n9G02MpyfDR2Xm1P2l7kCQYlIa4YBWZKTbK6MEZY/mbaPFb6hsUpb47HalmmMujeB\\n7HN8EkWQOVegpFnrmk6qGbABvUNM3v+hR53uuRqjwNoB7R0venQUqR8Hz72Mh9jf\\njzMcURr0+57hAmkuspKZnRDCAwKBgQDEvcHeWqDCVK3UsGW73v4ybdMRGdbP/ENl\\n6amOMguiX4mbJ7O65p4m3Qgc5j59l+iAVguNk7G1G2WN4p8irKbqDtcXpF4kGnSX\\n3uLNsNmJa5q7MPWemcLV02Gw3nonZ679l684UP/0ZZ91y8JEjYVP6IheVC7JXpQy\\ncbB8CqEcuwKBgQCKe7FsCTEKz/YIY/gsGkqQW4AQzGNZLuD53nsrJ8QXcLwuKh1p\\nHCRttM8BnMaxH+/e8q1OLCFBP4CV2OKeR6jY7v6zFmFoEpOxaymIfiY3sfmD5j6Z\\nV9tVy5bwBYFVJGj4JwVIjyNgmLkv1PesF30gd4VNCzbkUIpq4W2EIuni/QKBgQC7\\n2jPyi7ZT12bjXkrFR/aPUC3odjOWA9iWxrUPANn7AB3z98S1AN6hXQsSDQY+BX4K\\njB4b4JodwzsEbw5jnVcCxYi7GkaJUnlhSYBlxibv/76OXgEonshaQqtUphkc5vM/\\nUEYOD8lVInNPlm635ikUU4NiDh9eRuBaChPpXHzZYQKBgEKa5JzKNucSC4G8C2oY\\nq4gRJ1bDIDAL4MwYySHupOBFE88A9XzvGjLLPl/i5GNadUOwd5ysVVnqpzPWM9gk\\nYchBhmW3/+YpyH2GxG59+k1MN9hV/QE534xpoLK+ft/iNFiWptaZGlgC+ECdVEBT\\nDZFmy/Vz2NESPw5ZikCD6L3N\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"github-actions@kestrel-billing-311598.iam.gserviceaccount.com\",\n  \"client_id\": \"174361147252120425141\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/github-actions%40kestrel-billing-311598.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  metrics_enabled67 = false
  metrics_enabled68 = false
  metrics_enabled69 = false
}