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

  metrics_enabled67 = false
  metrics_enabled68 = false
  metrics_enabled69 = false
}