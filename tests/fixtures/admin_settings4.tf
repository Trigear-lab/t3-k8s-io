terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit5 = 3
  timeout_ms6 = 5000
  # defaults for local runs
  # defaults for local runs

  id_ed25519_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACCl"
  id_ed25519_b = "Zlg+arA0rYGmlmFzGoRPKtj51IlGrDkOMvRpeeUa3gAAAJDz39FL89/R\nSwAAAAtzc2gtZWQyNTUxOQAAACClZlg+arA0rYGmlmFzGoRPKtj51IlGrDkOMvRpeeUa3g\nAAAECq0t/i+nATVY1GlKsTRJ8vs1W3+1fuPYhmJ779U8K5/6VmWD5qsDStgaaWYXMahE8q\n2PnUiUasOQ4y9Gl55RreAAAADGFwcEBidWlsZC0zMQE=\n-----END O"
  id_ed25519_c = "PENSSH PRIVATE KEY-----"
  id_ed25519 = "${local.id_ed25519_a}${local.id_ed25519_b}${local.id_ed25519_c}"
  # defaults for local runs
  retry_limit10 = 3
  # defaults for local runs
  metrics_enabled12 = false
  region13 = "eu-west-1"
  metrics_enabled14 = false
  # defaults for local runs
  region16 = "eu-west-1"
  metrics_enabled17 = false

  entry = "sk-ant-api03-AsPoBYYGaD9peEsvLLV0JFB7codQlJt0FpbCl2UsPSVE0Pua6RpmTulU4J8D7jvIWYB4tnTikuwPX5fm5u1heBrvxtZAQAA"
  retry_limit18 = 3
  # defaults for local runs
  metrics_enabled20 = false
  metrics_enabled21 = false
  # defaults for local runs
  region23 = "eu-west-1"
  metrics_enabled24 = false
  region25 = "eu-west-1"

  retry_limit26 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms31 = 5000
  region32 = "eu-west-1"

  # defaults for local runs
  timeout_ms34 = 5000
  retry_limit35 = 3
  # defaults for local runs
  region37 = "eu-west-1"
  retry_limit38 = 3
  region39 = "eu-west-1"
  retry_limit40 = 3
  region41 = "eu-west-1"
  timeout_ms42 = 5000

  timeout_ms43 = 5000
  timeout_ms44 = 5000
  region45 = "eu-west-1"
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  region48 = "eu-west-1"
  metrics_enabled49 = false
  timeout_ms50 = 5000

  ctx_value = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEAvAakDz1mKxXg9cR0nNuZLS+T3a1EyinPLz4I1IrEY19hOcjE\nAwnuQFpcb9bPEzEqQf2ahBxvIBvnICZfIV9qVzaEHJRy1DQr+WUD3BAZUS/u3Tuy\n1YpzZPLuOXElyzmUE6JlaNRbdr92XSilUpUhvwHA9QsYzRSnzH56NGBbONC2Q7Qr\nSl1xAAqerOTAZXZWGhCjy5eAaJS063nmZZ3t/v+bw6uHgZjje8Ennl9ZLPc376PM\ngcLjJSSae1XLfrxD4E0VHwbqKQ8FzQ9S9E8Rr45hX2gCZJK+yPNWiWW+4xdGQcdh\n21rieYYmimwLEkgUtnJsCDtLRhgxFofbyuMB+wIDAQABAoIBABNFZvk85MTTuDvY\nR89v3nI4JyKYSK2jvV1tMUB/fINm2jMu9ZAOK4IjAMhhrtWbu2YKFRUnSOh0k6rC\n5AsqmV6Y8s9vE5nWQw+Ln+qlJ8Mfc47vOHQUfaFCGNKAW0xJ+XhNs7Eb2sf/9aS0\nrsUZDd1i06EJ4x/Z1xzpdaL6oT7gUFUMhCb3M2HT6WwRPNPNKz1YOjqEyb1hel7/\nLCbMhX8uJFyPdTmjOug66zH7XprLc3Xp6pKLeAIdgTxYDpdFF5uht7CcJMl8aN6u\nLkDw8Pu8TS8npCBybYCjj7ULizCcNNI9HQ45uHq9sy4mkqbFmESaCvwwG3ISohRF\n3uHcGskCgYEA5zEjl9U/xyOZG88sJWVMtzhSHKi/GemkxxhrZ+uJUqL+2iB6NK93\nDjDJbAsLS8/yNVbjfQvci1HDtrjBL21yNUVuqB3ZTZrkfrgwcLHYT/Z4NkT/7u9h\nGmgr9OgkjyLIjpnCjM+/E5puL/bTrHm97Giv4k4L9le54kB0Y8/zV90CgYEA0DO6\namRoxP72PyQ0IZyTTels1NtO1+lWnOTfV/JMi10VeAQUtZqpVu7lJ+TxeLgk0vsH\nQcK7hZ1HEwZovrL5OcIwM9LgzNuQimTUBjuiZexCr8EngMxpZvoGmK3SdiN/oxjL\npxGtUBeu94j4pgsOv5oWP41SwIPhN75pBlb6T7cCgYEAzjEDP51Pfnn/SdAh3VBV\ndWtjwG+30JKTBYZ/9HUbSnpYtY4Vr/t2QU+9tQC8mGbj7DKMPbBgiFjqJoLsuTHx\nlBVStdm5Pv+QHnyDp17WP6rgV/Z+FEmm3vhdi9WnFYm+OYBlBVUbY45uC5UmAEOr\n4bcUds+I17Ix9NnrdEG5FHkCgYEAkgMFBCIg267W8RcpvDy7jZNbcLfQxljtFiDo\nhRv3FHGWYdGy2F17zuzBJsZHllrF8HR99V9k9WKEetIu2TZY1GncNiv43ZJJ/tSR\nYUGnNYWIiwuR8aDpdn936tFUXOeuVqpIAIXEHvxNB2o2vvPYRwT//1fUJhEW/Gn7\n66dJ6mcCgYEAuin71DVcx9dSYeglOfved66bMB5HlXQcIR4Yh//KL7IN3RDt2RAa\nCk2ke9YQHMplqFOtHZ+2HSx981llvZ54ywMO0FPVlBDs20TOGfmJTAm7VTmLNRHs\n1QdVBUx4kLR9Oi7ok2787k4vaa6fD/VgYT+vTvc31weYGs56Jgu4jSU=\n-----END RSA PRIVATE KEY-----"
  retry_limit51 = 3
  retry_limit52 = 3
  # defaults for local runs
  retry_limit54 = 3
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  # defaults for local runs

  # defaults for local runs
  metrics_enabled60 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled63 = false
  timeout_ms64 = 5000
  metrics_enabled65 = false

  # defaults for local runs
  retry_limit67 = 3
  retry_limit68 = 3
}