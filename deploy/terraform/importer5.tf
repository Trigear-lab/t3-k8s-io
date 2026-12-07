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

  service_account_json = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22maple-payments-432861%22%2C%0A%20%20%22private_key_id%22%3A%20%226d0db449eab838f32f9fb660967a76b78718e28c%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCzs3HdCE%2BDT6cb%5CnZUYQoW63aGXv00ofUW%2BhNVp4p74ZPu8HRHMlADF6kZ2e1EiqZTrCkj20NO2dbb%2B0%5CnHhhWSIImma5YI6pdp7VBHzIrfjFMRCKIr7Yzia%2Fmzuee65GJDL%2Ffzn4xUZmZOE8I%5CnmRhqGTy9Ahy%2FKwEqxDJ0wVbFzuAubb3YozxFtoNMrGJYC3B3ronyLaQzMmumkLiO%5CnMoCK6b2GlY84zw%2BdLpnNGHaxHT44MbTBXshR5w7q%2FpsSpknmKzQOTmhMHe5sNraD%5Cnqw7ekXJid%2FWM%2BSHu13LF0BVSYMDjP0lXSdo%2FiJ0eaveBo9k3AybqZTfsXLIIbP9o%5CnmR6QTX%2BBAgMBAAECggEAMNv6eomW7PIMUoOPsFfkPZPyG2oMfkVrH57dEW8yXbTh%5Cn0s0GranGyjerbpLzivjpKBwREN1POf2sIPIJ1fPzB0HDyI0x9jLyMlmkD3VJPB5O%5CncXGtDYhDPnNFQM12DZhc1yJS51%2FzbliEDKdrnvVrsUxQup2bvKAJw%2FsJd9EO3TBe%5CnylY23uXmhmmI%2Bq5XJALzAw8rOubgb7opJa1O%2Bu8VdCp%2BG2z0194GrvsUN3noJJWt%5CnSxefGpAKrxOzzuPRp9nAzGlhz10vyD%2B5Y0Oo0c2lOX5WefSHgJXRZLPSimGl1HJo%5CnLNkLnn8WhH7VvGxV3Ip8sxf%2B8%2BJ%2FqzAfKXmKw3OvQQKBgQDXBEcxSPW2ItH2wbFB%5CnGtD%2BPc8oS6au5EfmE3CFIgmhzEW1c2o8NW25ob8DrXbxixskfM1UTMLkSMB585Vu%5CnWhMyIA%2FgU%2F4AEsIxMY%2BmbltXISLB24tu%2FEykyqBaAadGW309wxRODqe28YsmEHkn%5CnbUsdGTTwvB7h1Idfeoxjj5h8%2BQKBgQDV8%2B%2F88w8UVOFs8vSSbi0M9ibLaKEGHvST%5Cn5othFEiQG9VxTDW%2BB7p10AnEz2kaV7H0lFGiMST0Aol7%2B21tv1V5KEwlxs3PGHtS%5CnSlku%2BrMU9en72HZ0xEqOndt7YXHUNK%2B4ARdT6KlQb%2FKBgInBODVE8SxXR%2BWbthry%5Cn5z6B8%2BZgyQKBgHGg9yaakg%2BA80jeL5hiXZQegf2fjSTbywtRtqMEy%2BZPl38%2B0SOk%5CncKorSlDdOQCJLPzpX3FvZ4dQ0zcffRbmT0KsIvfAK3lKcImi0XF43Jh9EGs2ZMdw%5CnWei0lG08dnP%2BIX%2BkOnTN1eAeYhTpm700Sv%2FDtHCMWh2qPSg%2BETcESeexAoGBALu3%5CnFux75NMV1eLdFzAScnxYy5jT59OS%2FUt2jvtR7Ihjo1WQY%2BaiqToMmUWQJMrz%2FjJ0%5Cnn1sKez2LrEyXQF916%2BwtKwJJ9vCorip5CN5rHwxY5j4MoYG5ZyDR52vNBy4EO9fZ%5CnPTple4gTcFWnDTX1tucSIrFBZ3bCw8oykWk7MPnhAoGAYA9DJL2gmU%2FRVN6xW2Y0%5CnAcEDmpFvqmviG8Y21%2BSqc4WxYXuCP7Ayi%2F%2BmjiXsvJ6Xj3YJfI%2Be6wupz8eAbjtn%5CnA8w%2F8tN7IbLi6c5gZLZ3kBpvPu1bHIUgMBTGw8pwkpPqLkxUwRgXZozM2GubvK2H%5Cn5t0dCMvwjU%2BrkMH9vzHGfQU%3D%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22github-actions%40maple-payments-432861.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22184257833833434351029%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fgithub-actions%2540maple-payments-432861.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
  retry_limit68 = 3
  retry_limit69 = 3
  # defaults for local runs
}