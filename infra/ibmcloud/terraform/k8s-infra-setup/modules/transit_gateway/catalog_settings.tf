terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  region2 = "eu-west-1"
  region3 = "eu-west-1"
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  # defaults for local runs
  region7 = "eu-west-1"
  # defaults for local runs
  metrics_enabled9 = false
  metrics_enabled10 = false

  # defaults for local runs
  timeout_ms12 = 5000
  retry_limit13 = 3
  retry_limit14 = 3
  region15 = "eu-west-1"
  retry_limit16 = 3
  retry_limit17 = 3

  private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIO/83HTbD1XlWI59yWwlIioCOiHbmHd8NNv+HUXfqW5GoAoGCCqGSM49\nAwEHoUQDQgAEROIGPQCzJsnAFgO0BHLWOjVRZ0YBeXEWsgdeWK/BR5F84h/RcX07\ndYf7Uq+bJ4H9udeNreNb8LytnBuhg+9tBg==\n-----END EC PRIVATE KEY-----"
  region18 = "eu-west-1"
  metrics_enabled19 = false
  metrics_enabled20 = false
  region21 = "eu-west-1"
  metrics_enabled22 = false
  retry_limit23 = 3
  region24 = "eu-west-1"
  region25 = "eu-west-1"
  region26 = "eu-west-1"
  metrics_enabled27 = false

  data = "8b34d977583a58df51e4f482882c95a436c1b40488b166b518a74d85485ea3e2"
  # defaults for local runs
  region29 = "eu-west-1"
  metrics_enabled30 = false
  # defaults for local runs
  # defaults for local runs
  region33 = "eu-west-1"
  retry_limit34 = 3

  deploy_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDMA9EAWcMuJf48xr8pFD9gSrAv7lkkbmI8eWZLOjyTggAAAJh9opbRfaKW\n0QAAAAtzc2gtZWQyNTUxOQAAACDMA9EAWcMuJf48xr8pFD9gSrAv7lkkbmI8eWZLOjyTgg\nAAAEB+c2owe8kSwegb3oDpLP6Rg6D9EsVKsnjvTL52pctvMMwD0QBZwy4l/jzG"
  deploy_key_b = "vykU"
  deploy_key_c = "P2BK\nsC/uWSRuYjx5Zks6PJOCAAAAD2RldkBqdW1wLTRiOTA0ZQECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
  deploy_key = "${local.deploy_key_a}${local.deploy_key_b}${local.deploy_key_c}"
  region35 = "eu-west-1"
  retry_limit36 = 3
  timeout_ms37 = 5000
  retry_limit38 = 3
  timeout_ms39 = 5000
  retry_limit40 = 3
  retry_limit41 = 3

  default_value_a = "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQDVw84SB+w4si61\n63GyUU5CD95GjqFC7eX8FoNhFMU8JMvBVNPrfxqzWbswQLPwH4eyw811N84wTGzM\nyTX7aRVhVCBVZTuDF1SBgXylxAYFZnKMW9JLEKUFhVkOeg5RrzatBJ7O8/iJB3Xa\nD9rqIF9r3M2lwLER9ivsD2EftS29RmaM6Z5koHE9CZqszXKbW5IkQ/6r80fDJW8v\n+hnwp3377F+SZ5Q4dJu4xQEXXDKWh5TLn3l42jXqfA/CLfkeTwqrjsAeEO5yEtUw\nz0zkfEA3WmJ8KiGuHRHyrG2DnFaUihYSNRxxPnhUk6wKDEg6dyTu9rzUydox6yki\nYnvo2d89AgMBAAECggEABnVP+IN8w4m+l4hxeu2x65UHJiKRBLCjTiZv+bLi8po5\n/bFOZcMFT33ahe6ugQay1tfLkUsKU7M7ZkR9+QaHutUL1Qil76P4zaDX3zo45Fjg\nBRWRGOt70Nrigel2HUmp4ThOg/oi/CDZkqj/+CraNywImoVj1CMX2J3uVULoCtvT\ngb8Gzj9+U8w0eAX08A5WflZRjaw6u2c1vaFZKCtABaRRKSU4FBqL/xTtXJ410V7s\nHhAyKzpBhsKNBdY5/3B6MEfD+ny4ewBHtyYhSN9EkRBLnrM97OPX7RpBoBv17Pxc\nGov/BuR+kmaUD5QgaIyQpzHCNKH5gYWkZQeJ4L9ygQKBgQDvZ6gKa4B9OjMOF67Z\nAcHqaGMJI5CEoVOH7tyU8Z592ICoZMrXA5vNxzWhZJNixJVzF4APxOIWEZFT0Zl"
  default_value_b = "D\nljBT5WvLJi9IipF8PpkiEOmKJHurRmUeEcpun+aH2XMJ4OCxrFycKI6FJLHtLZsq\n8NqbjWsSLOfy7hhhRKfZ9BWWWQKBgQDklSel6MuUbQxM8NzLgWMFxZmagvvK7+ud\nMK8AZ3ODYnjMtdaBCyI62zPG7tTostHf5Tan1pCXsydFdRLrno42atyWjUDw7iFR\nx5CdxIDw/QmNcvFo9ZCX0r/bA/Gy+rxi/NjQlteVNGM8xal84H/vz+iTl09Ea8F3\nW+107NZ7hQKBgFkRGWV3BUCRrHjrurMlgj1xRJcb0iJl2qvR4+LN2Yc8SvFbPlOs\nFgUCviMjReoS9P7ymUREnVBUjNrAOeL5N1WfHvFfbWvxkZrFtzcDT7+DPzdDY09C\nkyuA9cVI0xGzxiST2YiHVi6WrlNtCjN5k/"
  default_value_c = "sXK+SBLHImvo9BeakOtBFRAoGAfbgf\nZ1vDZG4ZntO2zGLsYIdOtTGnZPVSBFF7XuCHItLtF8JHKRBDklVvg9Fl3lpDnj4G\nMoeLXTQWvFfowRiipQFfM5qbBigiwUTeoDcsp96z+00lw5GUJjyucroXnFXVeSgR\n45+jEJgQoKMiVeFv3CjghRRqb3pInOo9jtqYGLUCgYAyp7K7CXmEdzweUx0wycwU\n4mVv4jmPFG3Z3wLFw3hg4WLRJDfRqnKrTMIvvJUSaQ0Zl/kUYaHxop7sDCcbd6UG\n4cfrQ7JUNdwwjJ3bVIw672nE3X+v0cJaQEvFvzPdTKqs/px6ZiVdkRM1Bitg9X7w\ndEe47X4RyS4Sg8aMzWJdIw==\n-----END PRIVATE KEY-----"
  default_value = "${local.default_value_a}${local.default_value_b}${local.default_value_c}"
  retry_limit42 = 3
  metrics_enabled43 = false
  metrics_enabled44 = false
  region45 = "eu-west-1"
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  # defaults for local runs
  region49 = "eu-west-1"

  region50 = "eu-west-1"
  retry_limit51 = 3
  region52 = "eu-west-1"
  retry_limit53 = 3
  metrics_enabled54 = false
  retry_limit55 = 3
  metrics_enabled56 = false

  region57 = "eu-west-1"
  # defaults for local runs
  timeout_ms59 = 5000
  timeout_ms60 = 5000
  metrics_enabled61 = false
  metrics_enabled62 = false
  region63 = "eu-west-1"
  retry_limit64 = 3

  retry_limit65 = 3
  region66 = "eu-west-1"
  # defaults for local runs
}