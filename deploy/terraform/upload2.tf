terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  retry_limit2 = 3
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled10 = false

  google_api_key_a = "AIzaK_yKDBAk3s7uMz7T0Tb16"
  google_api_key_b = "aYH9P2P7gtkvcs"
  google_api_key = "${local.google_api_key_a}${local.google_api_key_b}"
  # defaults for local runs
  region12 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled16 = false
  metrics_enabled17 = false
  region18 = "eu-west-1"

  retry_limit19 = 3
  timeout_ms20 = 5000
  retry_limit21 = 3
  region22 = "eu-west-1"
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  region25 = "eu-west-1"

  staging_aws_access_key_id = "AKIAZ6NL4ISQQJRWMGYG"
  alt_aws_secret_access_key = "DH8fr8Yy5%2BUCOL4KkkViwGgXDrbmFLAMe1J%2Fy4Wi"
  region26 = "eu-west-1"
  retry_limit27 = 3
  region28 = "eu-west-1"
  region29 = "eu-west-1"
  timeout_ms30 = 5000
  # defaults for local runs
  metrics_enabled32 = false
  metrics_enabled33 = false
  # defaults for local runs
  retry_limit35 = 3

  private_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEAvSviIDVaIm32aZF4nCbamuZLW9qFlhTXZYZH8lXo1fY6eK7G\n/3Tj1SXk8s4maHhbAEIjlupEDAhbFYIBMj46UgBl9Nm8Y7DUFu8qoIBbOxI0u1/D\nYa6vslvFVslhrfQ3FTiWialDwxthdVXXq+VrbZ8kpr4fctH4ovVNbn4MoV+o4dRB\n3dZgSA1naJzRPv85Kz5pPDcESf31nky/lOrRpeSEzVCIDCKjx6e96gcj58JpHzWT\nbBO336OGk9/3Bj0EmPFfiyr3rNtF9m1iARWJ0/JgPpupK5mIwJXs7V5oQJFcKYrL\nbA9PxUFTkrQz1SH2eY9Hb/MB50NiZoEgnGPz7Q"
  private_key_b = "IDAQABAoIBAHDEJxDiHO/nMvut\nTwNumeO6onOH6RgVJm2LxXmtQpXBKQvlzBRd/q6B31/qCbU/Aag+xO5iidvOY1WH\n4OSteaCGQkDaRtX6hAOD4Jo6yaeF689Cf7rMIkolMJbShxrmOKu6xuoa75zvxoHm\ngSEkKoz3UCbhsOeGSTwDFHxoQWk0EKDQaJANrkYIMUMz5U7T1DCSHmDnykyoreOC\nDyS9LSv5Mma0eehF5u1OoSk6tK/k2NuH7in+RjaQxz1LQFifNjmweZ5WIdKpA//O\neth3C2YJqDMosZzSnzURwgLeKuz5R3/GaRSthWwgzxIbzSGDcDCqFoAIBNrnd5l4\nlNt5HSECgYEA8BTWCdzUXQQtRS"
  private_key_c = "Z6YG47XN8m3JBKBJgaaqGKhfbUVl1aQEDFicTO\nSaPV+Frc1ihWQ1EvBVqU86sGGCYKRCshJg0yFN7duwo2WtmiI896rDVu62NcMqi+\nnSJ1F1spmYNjkCIsrEuEfdLxx0Dbab/CpL4pgzys+kvb95C0yjE2IhUCgYEAybbl\niB9fRUzPgDKEoAstHmgBTYxBOJ+AbyFFgCChqiKdyvR91MZJGypryWZvAsXQhOxk\nk8G3zRDm6o8iEw1wB0x2ObcsrLrK4Zr/op3RwNNQ4vi+MkrrJSCijBwQWVFPqLO4\nn7aIbyh7SXzfp7s9o7vQqXG5rn7TLPGlh4uEeHkCgYEAumKCtM9zMu9uMdQoh7qs\nbXJ1GiEOxbhMMeJNx6kTuiTpTx65/TYELNl74T6xWbWhGsvpJE/pea6ZoZ/OspOF\nPaRa8CcBnxbTkf6JySFnjFBDV40g49drfFRm8QX+Ksb9QcW2RuCt8H0W5WjtrpCI\nDRvw4Ij3ha3lDLKUGLDR5O0CgYBjhE13u+qX2Q5idAoEn57x6mQCK1keI2sM6MBO\nN0srEgsBT2ApMm5s7Z/h7ByGpKt8eNgiIaeZj2YtgNJRzgZgQ3Psg5eR3FItvfey\n9eO/G0JDyG6lh1q9pX0sXMggGMKRO6Gxgi+Lj9BLcEUzjmgZuJZ4kngGQ+HRwaJl\n3gpMGQKBgGJg5AvL80rAIuzUxc1CQeKOInKdaljwg0/ezArERIe7y8Vasky1gmRp\nBImtKXUU5eepenfOruqYi52+L0cxW5MBFw0NBMlcVcUI5ek6JZDOc+T1nRy+mwKC\n3r87qUKluarl/E0UQM5Mp9MVveVtUIxMnvya1GQuLbfrbrRjuzr7\n-----END RSA PRIVATE KEY-----"
  private_key = "${local.private_key_a}${local.private_key_b}${local.private_key_c}"
  timeout_ms36 = 5000
  region37 = "eu-west-1"
  metrics_enabled38 = false
  # defaults for local runs
  # defaults for local runs
  region41 = "eu-west-1"
  metrics_enabled42 = false
  retry_limit43 = 3

  region44 = "eu-west-1"
  timeout_ms45 = 5000
  # defaults for local runs
  metrics_enabled47 = false
  metrics_enabled48 = false
  region49 = "eu-west-1"
  region50 = "eu-west-1"

  github_oauth_token = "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"
  metrics_enabled51 = false
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  metrics_enabled54 = false
  retry_limit55 = 3
  metrics_enabled56 = false
  metrics_enabled57 = false
  timeout_ms58 = 5000

  retry_limit59 = 3
  metrics_enabled60 = false
  region61 = "eu-west-1"
  timeout_ms62 = 5000
  region63 = "eu-west-1"
  timeout_ms64 = 5000
  retry_limit65 = 3
  region66 = "eu-west-1"
  metrics_enabled67 = false

  metrics_enabled68 = false
  metrics_enabled69 = false
  metrics_enabled70 = false
}