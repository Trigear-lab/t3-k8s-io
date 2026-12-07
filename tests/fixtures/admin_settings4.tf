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

  rsa_private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCyfU68vyT99Jia\nISr+HuliOouYGwFlnTuiwaOwbomv+3FTwRY9fRjm6wo0I4f+MC5X63pYtMRG3wmE\nFZItt1J8hdq2W4aY0wgb/44sk0kR7X9IK7uX++r/FIRdAqW4hAE8+jnuXHDC+5Kh\nmJBiJkcnfB5NKeQJRp1n2oeeHsWkTZor9SUk8vb4d9ZlZbHNTSGZ0IryIf+cM6Rq\neCov8J5MsmVhuVNBxEPy/u6LRRrntc7t9CLSf0ZQCNoB/E/DC083PRIyMzLO/2if\nIYn9/FH2sM0vtq/6YPxGF7aj+yy5KjR2Q28SzPTbPqZVIPZlD3OtvOvS7szAcpsi\ndHIgAvH3AgMBAAECggEAfmDRFj108Md2IXOooEO81ctEOc+tPoiEyCm5P9wUa2Fq\njXXizGi98Aqtr9sUmDr/JUta1mIvs0qKz1YCqZHqurZ/9Kx7ccvCKyjYPuGOVD5H\n6A7nBabebfvV+JE+S5ZT1hwKVqZnRPehi/+dA5G8wc1VGye1CYhRPU5yxddd84W7\nbCx2mg15f1j1JdUAy27MpgLMe2tWpHOERGtfoQtyW9F//EmzzqagmqYez2uBCf4r\nndOHlbxnOVDTDNfl9Cl+V3JRnVZAM/3x3/W8WNnT3ugTZ14LaXEbMVTPyvBlEqtc\nk0SXK7MR6sAiQx24K7MGLDYM3zSJms4JmUVjLOWWKQKBgQDkYArHn+18Cq+byEx4\nR8muC6fTb3IagYyUyyaLQF8RuwUySg4W4w/g7CymmqBKz+/n8qTekDc1G0lWmYzF\nEjQNkkrSfpvBS/jrjNUU+vD7zNkkCmhlEtK4V6ZF86ldwdnihDfoLe0au0j5sb4n\n5I7MUElnR6KGy86NPGZXFCFeowKBgQDIFHw3Z/gVCG/tsWIfEM/BRdBM7yIr3WXR\n5O7QK/S5Ug/opK06FYEUEUWb5Jqua6rLYXcJHGWqX3Q7wD+NLyAZPS5a3lqLiJuM\nzPbwKuceqNdmVAra/H61sr1HtfCzP7cGzrxtzqJwsVF5qpXp2jS9/Q2xMNznq5Dv\noZ5D0Ir4nQKBgQC0MGcw/KmHbnMCajaTzKh/T6j6NXuFGGRQXj2qL38TYUmHVVDq\nk/tKT24ngecpQAmdLCETjhxRJZdm4b5lG6jAcIXisYy5JfVf/P1/EUQkmItXWXLn\nFMP4OQfzN36RgEsm44WtBteGePDqOmi71yUoZcyU1buRuareWyKwYCy4GwKBgAm/\nfcHRTfPwYkupXcd3sTeQaDKnX/nVIpXUWpJH4fd5eQ7znwD6dTx+Du8mdybSVhLs\nn7kQ6h8f4XDbz/zX8+9m3LBOrwinUjTM86cF4BbNURlKNPEwZhgCKlipE54YF5m8\nTs/mxmFJMlgEKKOpHvK2tokQgWLEKB6UuDpDmdG9AoGAOfj6tzKZYgWbfasvbTyJ\nQJb66zeVsBuLaadC4vdpK0f+YjKVh9HCIFpd1RxtN/vDWfq0yWMzIcrH4XIuj9NQ\njqIaWyhDLy42Gw5noVonXckgrngkSd7+/eGj+orW6VRHIt+CbjOMWaQ8D7O4NfWK\nD5l+beMLKqgBZzULi2s3hWg=\n-----END PRIVATE KEY-----"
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