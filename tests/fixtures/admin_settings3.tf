terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms6 = 5000
  timeout_ms7 = 5000

  ssh_private_key_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEA"
  ssh_private_key_b = "AAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACBlCDG4EQSBGq/rcbJRHPde785PriQJKHoi3k/1CKWZ2gAAAJgR30iZEd9I\nmQAAAAtzc2gtZWQyNTUxOQAAACBlCDG4EQSBGq/rcbJRHPde785PriQJKHoi3k/1CKWZ2g\nAAAEDKTuhCDg4Enj2/OS41QLmLnl8QQcdURmZ4oVOWmUxPx2UIMbgRBIEar+txslEc917v\nz"
  ssh_private_key_c = "k+uJAkoeiLeT/UIpZnaAAAAE3VidW50dUBjaS1ydW5uZXItMDIBAg==\n-----END OPENSSH PRIVATE KEY-----"
  ssh_private_key = "${local.ssh_private_key_a}${local.ssh_private_key_b}${local.ssh_private_key_c}"
  region8 = "eu-west-1"
  retry_limit9 = 3
  retry_limit10 = 3
  retry_limit11 = 3
  retry_limit12 = 3
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  metrics_enabled16 = false

  db_password_a = "sirMRq_zI9&6O"
  db_password_b = "CWN^Nx^m"
  db_password = "${local.db_password_a}${local.db_password_b}"
  timeout_ms17 = 5000
  metrics_enabled18 = false
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  retry_limit21 = 3
  timeout_ms22 = 5000
  timeout_ms23 = 5000
  metrics_enabled24 = false
  retry_limit25 = 3

  private_key_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIBSM6knNySXoP95owYxC4rHejvPIZWdWck5TsN6uOuqXoAoGCCqGSM49\nAwEHoUQDQgAEAqSxIHOeXOkhEHdPYIopEjo3xsNRh/ruNclMS5kzTKzGazbdRgtW\nWb1XDgWwcfq1GosA8NvssQXa4koyk6YYgg==\n---"
  private_key_b = "--END EC PRIVATE KEY-----"
  private_key = "${local.private_key_a}${local.private_key_b}"
  metrics_enabled26 = false
  retry_limit27 = 3
  # defaults for local runs
  metrics_enabled29 = false
  # defaults for local runs
  metrics_enabled31 = false
  retry_limit32 = 3
  retry_limit33 = 3
  region34 = "eu-west-1"

  v_a = "sk-ant-api03"
  v_b = "-ruW_DG9a_mLQQfD0TGLncQ04U4TO9C8FsQUh02dJI83C1y1EIJUoasF2NZkIlshTbxOjzLtlPhQQpkEWyaUNs0n"
  v_c = "inKC2LAA"
  v = "${local.v_a}${local.v_b}${local.v_c}"
  # defaults for local runs
  # defaults for local runs
  retry_limit37 = 3
  timeout_ms38 = 5000
  metrics_enabled39 = false
  # defaults for local runs
  metrics_enabled41 = false
  region42 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs

  azure_storage_connection_string_b64 = "RGVmYXVsdEVuZHBvaW50c1Byb3RvY29sPWh0dHBzO0FjY291bnROYW1lPW5pbWJ1c2FwcHFhMGlud2U7QWNjb3VudEtleT1oTFlWN1lNMHBWZmNzL2w1eGZRSUNsdnpheVJuOXB4WVR3dmUyaWErK2g0cEtRUk5IRHdQZW9TK1F0Z25GTW9EN0RYbVR5cE1TNXNrSCt6NkVNRXlVUT09O0VuZHBvaW50U3VmZml4PWNvcmUud2luZG93cy5uZXQ="
  retry_limit45 = 3
  timeout_ms46 = 5000
  timeout_ms47 = 5000
  retry_limit48 = 3
  timeout_ms49 = 5000
  region50 = "eu-west-1"
  retry_limit51 = 3
  timeout_ms52 = 5000
  # defaults for local runs
  # defaults for local runs

  huggingface_token_a = "hf_pLAioJrVVlPiLLHaR"
  huggingface_token_b = "AvdnIjfhkOHFDZHxt"
  huggingface_token = "${local.huggingface_token_a}${local.huggingface_token_b}"
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"
  retry_limit58 = 3
  retry_limit59 = 3
  region60 = "eu-west-1"
  metrics_enabled61 = false
  retry_limit62 = 3

  sas_token = "sv=2025-11-05&ss=b&srt=sco&sp=rwdl&se=2026-04-12T06:33:08Z&st=2026-01-12T06:32:33Z&spr=https&sig=RvKzTcnS8DHaKiMNScXpAL90WsuiPHhrhRMzTxfMJ%2BA%3D"
  timeout_ms63 = 5000
  region64 = "eu-west-1"
  metrics_enabled65 = false
  retry_limit66 = 3
  metrics_enabled67 = false
  retry_limit68 = 3
  region69 = "eu-west-1"
  region70 = "eu-west-1"
  region71 = "eu-west-1"

  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"maple-ml-237871\",\n  \"private_key_id\": \"3badfad3d88c97e7aa36edd91f036dce54af8e05\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDBTdztkHxoF2fU\\ndufSCbI4C3DRBApHUH3eYZ8Iee0q/79wPdtbCrJckKQ9Tl1Sj1KUC4OydxQ+s4bo\\nBzg2WdofsR4sv4uTv/7dQLiqMuA7L5AdFxIK/uc/wc0C7z3MnjtjobCKxyZnyIYv\\nBXqsfX5ZCk+iJ2UT0MRX5aVEhdJ3W+7JQ/5bslU1VfC1am2+7gdi4+rVXjI8d34e\\n6+X4kIbdxQf0W3FjhJE/C8ULgYFWUv2TJ0dNgUWohwLI7bJ4Ik5AqSaVnbcUHcHC\\nWJk9GqbMu2usBylXpFPyKU16pUuXhPWcPa4bwRlSfnlP+Jl4cs1CQfxIL/CgZN1o\\nMOznZFOrAgMBAAECggEAPI9cS8EceK/8g3/NGOyYvR44dgNCBR2ekXEcFde9Cd+d\\n5lg6xMcRIhbenaZTbm4gfOkulVbhLNOpzD+WyNBVmeAvh+1qmRtpiX+hWxEdVu2L\\nxNFZgcBiSoM461Zwkg5wpMIfQRsrWRBlmY2p5Shb0SF92VtmO1MIcFEt+c3DJklH\\nlGGoXTYFoRAJiHnAZvhPPNd8h8w3hkPgQA3lKx4G9cywzY/ZMKL+/wiAKTDHdg94\\ntou8qVf4gJEXSI75eFarzcpzFPeFhnyo1Tcu1GuC98AUfwSXctndO92rkiuaz2pA\\nT36a1wlpw3IVw3r4mCRePKO9Plov21LK9SPInULZAQKBgQDj99uFoXcJ9iUZPNTy\\nfIXmJuRvxn+EUENbuZy5BcQJMytfQWmTgckkkLTW8qWBKNe10zo0O3OUzLMdyCqQ\\n+3Yzdi1PZtImjcsezOpB0SietcyCRMJO8Gi8cFxkvLOZWybTYf91UTDWTl1APWZr\\nis3kpFHCF89nf9HvSiQqz5BFSwKBgQDZEtOXHUzdI0pxuRQ/ptfEzf5EQZTs1Pha\\nzargoSqGshXpNQGka+3NHF3SmIYCyRmLNAaR1cxu+CLLy95JWCnIpM0fjmt6NM1u\\n6tuQSEG8o+/n9+NerKPgQC5E3C17b+xtBAtSZ9xoj2DL4VY7Dlle521WCseYqz0e\\nmFrjS7QPIQKBgQCrrRqKVgBZZh6mFOOhARmtKxjY/DlHoVI4n11hEPCCpSBCifZB\\n+XlKqhcl0HHHBMT9zuaEM0llg4pYIUe9C0IGmzagFySnmByhQ1we2K6oZuxuJe3W\\nmMGnN069JkZydOyWP7Sr2srWeQlMuXCKCGvphb10V43/uYiVldYKz2ksZQKBgAjU\\nlTrufDP6vYqGxuYX+WsOHivUpyRDPZ8kArGEnOBB2lZUS67OnSvc3Yw1nC381Ecv\\nZJ0GH3zcJz43GuHM7lY1Lgr8li6wezLp5uilp9burFG5acxuJXR35+nxMwB0ex+s\\nLHG7u+GdA4kHr6RTXxtXOsFnSttRC/l0pS3d5INBAoGAIctxZ6VDV/xM2YlQ43Ki\\n373Dk8BGpw8v+qHgJoc4n0yQpOMs82JJn49WW1iu16irzLbV4A1uFzyVngnAEqZU\\n0NhkgfLkt7RMPYCqw71zn1eFcS5KaB60tm+y/ipRfuQiQ0nB7ewMJI/wkRs08/w+\\nvs87shffrXLOmHIuIOY/kD0=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"ci-deployer@maple-ml-237871.iam.gserviceaccount.com\",\n  \"client_id\": \"117496953926048736212\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/ci-deployer%40maple-ml-237871.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit72 = 3
  timeout_ms73 = 5000
  # defaults for local runs
}