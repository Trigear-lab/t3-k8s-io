terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  metrics_enabled2 = false
  region3 = "eu-west-1"
  region4 = "eu-west-1"
  region5 = "eu-west-1"
  region6 = "eu-west-1"
  retry_limit7 = 3
  region8 = "eu-west-1"
  # defaults for local runs

  content_a = "hf31Q~prNPmDLYWYI_IZyYkG"
  content_b = "6KT~"
  content_c = "sCBNbLpILsy5"
  content = "${local.content_a}${local.content_b}${local.content_c}"
  timeout_ms10 = 5000
  timeout_ms11 = 5000
  retry_limit12 = 3
  region13 = "eu-west-1"
  metrics_enabled14 = false
  metrics_enabled15 = false
  metrics_enabled16 = false

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIAj60EQlxmFnDSDJYW7iOzLyYY5VySIYCvS6/G3Rqy3voAoGCCqGSM49\nAwEHoUQDQgAEWTk7qWmyrtduaDwYmI1cOJS82sMW/AotVI2/TMyqhaBLPTb3avuK\nmcTRvS9fRiBSPPQ6D6S6GJAGEK211wUkdQ==\n-----END EC PRIVATE KEY-----"
  metrics_enabled17 = false
  retry_limit18 = 3
  region19 = "eu-west-1"
  metrics_enabled20 = false
  region21 = "eu-west-1"
  metrics_enabled22 = false
  region23 = "eu-west-1"

  metrics_enabled24 = false
  retry_limit25 = 3
  # defaults for local runs
  timeout_ms27 = 5000
  region28 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  openai_key_a = "sk-proj-bz0i9W88nosqfieopaKJRhdkv8GCJqezAi9Zo6nH-tT5oYr_l6qIaTzHiyhdJWts_qPyAAWygyT3BlbkFJiVdo4Ly41lDUo2leBVnOSbji_jtu50l4nsUb7AxZoKmZZydxSseReYN9qL0TisS"
  openai_key_b = "1ZTOF6SAeTw"
  openai_key = "${local.openai_key_a}${local.openai_key_b}"
  metrics_enabled32 = false
  retry_limit33 = 3
  metrics_enabled34 = false
  timeout_ms35 = 5000
  region36 = "eu-west-1"
  retry_limit37 = 3
  region38 = "eu-west-1"
  region39 = "eu-west-1"
  # defaults for local runs
  timeout_ms41 = 5000

  region42 = "eu-west-1"
  region43 = "eu-west-1"
  # defaults for local runs
  region45 = "eu-west-1"
  metrics_enabled46 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  timeout_ms50 = 5000
  timeout_ms51 = 5000

  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"zephyr-platform-731708\",\n  \"private_key_id\": \"fa80ce8430180079b672b05cfb4d8277caf120d0\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDAfW815SftpRjN\\njJjBTu11UEulezPr4NCcd12mb8nEX0O/3LIJbH+KZ/+3e6QQTixL6h8aLW+qgY7L\\nOxksaz8z2wpMiER11x3+KGeFbtQjN4UWpbokIgPcOsmxkHBTPk8wnFMyaXMxBg26\\noY93QnW7TzWkvkElLEgVU7MMZS/PqVesk9ayUcjafDb/TLppu3o4rJ0iTZe918C3\\nrtU5Qx/1Jc3X0BHxpTKPyAkMxdsl8cdZX5uJn0lpCK1BkbmUFqppnWu/9Ghhq/CZ\\n4eJkkQEn1JSSxlW7cyLtiHX8+ZnagkYcwzxgSC+sKnit0DeB2bTaLx/Svy/EHNv+\\nqsTakZ3hAgMBAAECggEBALw5rAbipzGt8FwHMNRObsr5ko8ls3bjZnqqCmyXAZDB\\nqwkxMPMgInNgEOEFyT+cgZpWPMWnSntLpys6Bfq2gJ4fgamm0nL8wLpoHhqPbmdl\\nggHMWwG8NVQkNFgqqnvsARnCs2QnU1nL1p76HsT6uw9HfGg1FpTYAUDBkOL9C0ye\\nU7ZVwjZnfj4jR7N1vdBHc6BmcmENI6IugcFwCLfBS/GmVGpqifhoeLgTFgLNVxoH\\nibqlDW8p92T+1Y2HYCqzAU08PwdrbMJUak0KRc43pjQ4aggRDgDx5kxiIzE0DtWl\\nDut+AZ5d4JjZqKivNH0L6kDgGLm79ZDXRBbuIO3a3HECgYEA52dV7bd1cFfKcPWU\\nmExer9GSwIVDMsZsU89637b/eXAebF6e5gMu9riHSDIZzy94Eo09bPhD4JQcAHvJ\\nOm82ypvmw/tkz//Ba7XLGwJM4Jq5sSQtAPnhpNGHaKR/1m5Wmse6XdNrcH1+Kgqg\\n+l4bG5BU4o5W8FG0uRZ6iTf8/MUCgYEA1PM6l6CYAonGYgMIzRBGWEZgThrOuAr5\\nHQ2maxsCY+2lEStIoojATIMzi+m29OVdE8VBaoX3crHdvI3epwbai5kzd/DP9QEj\\n0grtVqfV/eLAuBqIxM+xpyZWLkbJP+kPpve/MNTbUBdIekxO9si4RR37Oqa/91Tb\\n07UXZgPN5m0CgYEA1lwth6aZTdalm/qDCopEdI6paVqJo3GYTBM5eiAljTNFm5IT\\nlHOCf970wvZWXk1U56qbKmTZTCMnxXLmOBFqKko9fXNWMjBz1vlzCrQYzz/FoMko\\nP207j9jhnRg1rEhORdebVutQ7cXyp7Ns6EFgzynm2HCPLNQjnAmsvYx1+RkCgYEA\\nvxyKuQmnYp/DKrMOcvroJtECHRZx7znp1+koMXdL7eKZAY+W4EdaTVByMl7Nk3tE\\nzTl6O99+87AtD8tCxyOffyk+x6WW/IrJWvfziJGXuwKFcrRdikPba+c78MwWUQUY\\nxwAQ1gIx0O8UXK2fMFtzBJSjoz+DiLTflGAxX5yKbQECgYAKRjquPYFhE2pqRFZ7\\niWW8YTjIiLvoUksdhAABMl0lkG1HaZ/q5X7iX/csKSc4b/AonFT7QYPIoCmXiwBG\\nK5mcm4+q2ID+lr+mCxhg1mPfEzOuzxkyhmxvn6Y1tvNtJ9DzshET30hTsm5xjgyg\\nvROoIKlpeyS7CwpBuky2t0Gm7A==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"bq-loader-9v3g@zephyr-platform-731708.iam.gserviceaccount.com\",\n  \"client_id\": \"197151398649166694347\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/bq-loader-9v3g%40zephyr-platform-731708.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit52 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms55 = 5000
  retry_limit56 = 3
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  metrics_enabled59 = false
  metrics_enabled60 = false

  edge_es256_private_key_b64 = "LS0tLS1CRUdJTiBFQyBQUklWQVRFIEtFWS0tLS0tCk1IY0NBUUVFSUY3TC83ekJiMERPdFphQXRXNmpZWitIUzAyUStrREltMWZyMnNpa1V0R3BvQW9HQ0NxR1NNNDkKQXdFSG9VUURRZ0FFZzh3VnNhNkd0eVZycFFFU2ViMVQveGw2c1o5VEhIWXl3M3ZoejJxRXNNb3p6ZlBnNVZUVAphcFhaT0xTRVNjOThZR0tBcG1RbFZOZ29URzkwWlhtaFpRPT0KLS0tLS1FTkQgRUMgUFJJVkFURSBLRVktLS0tLQ=="
  # defaults for local runs
  retry_limit62 = 3
  region63 = "eu-west-1"
  metrics_enabled64 = false
  retry_limit65 = 3
  region66 = "eu-west-1"
  timeout_ms67 = 5000

  retry_limit68 = 3
  retry_limit69 = 3
  # defaults for local runs
}