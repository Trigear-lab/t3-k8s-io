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

  retry_limit72 = 3
  timeout_ms73 = 5000
  # defaults for local runs
}