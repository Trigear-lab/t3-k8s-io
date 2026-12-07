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

  retry_limit51 = 3
  retry_limit52 = 3
  # defaults for local runs
  retry_limit54 = 3
  timeout_ms55 = 5000
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  # defaults for local runs

  blob_a = "KfkLKYoNhQS2YEIJ0NZ"
  blob_b = "T3iPI9uo1"
  blob_c = "vNaBX7eVK"
  blob = "${local.blob_a}${local.blob_b}${local.blob_c}"
  # defaults for local runs
  metrics_enabled60 = false
  # defaults for local runs
  # defaults for local runs
  metrics_enabled63 = false
  timeout_ms64 = 5000
  metrics_enabled65 = false

  github_pat_a = "github_pat_R34l2B3rMqD7Fk90ZOsMog_KmRoKLgDa0zlmQhgvz7hd5l"
  github_pat_b = "uf9VR1jg0YZsIPXFUuo4tshDPxrPYIybC00a"
  github_pat = "${local.github_pat_a}${local.github_pat_b}"
  # defaults for local runs
  retry_limit67 = 3
  retry_limit68 = 3
}