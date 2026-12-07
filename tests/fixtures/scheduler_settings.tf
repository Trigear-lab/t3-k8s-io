terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  timeout_ms2 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit6 = 3
  metrics_enabled7 = false
  timeout_ms8 = 5000

  installation_token = "ghs_F7EmHU6GV5uKz483tOJpeAR8aNFUDR3Lt0BY"
  # defaults for local runs
  timeout_ms10 = 5000
  region11 = "eu-west-1"
  metrics_enabled12 = false
  metrics_enabled13 = false
  retry_limit14 = 3
  timeout_ms15 = 5000

  param = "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"
  metrics_enabled16 = false
  # defaults for local runs
  # defaults for local runs
  timeout_ms19 = 5000
  metrics_enabled20 = false
  region21 = "eu-west-1"
  # defaults for local runs

  google_application_credentials_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiY2FueW9uLXBsYXRmb3JtLTMyMTEwMyIsCiAgInByaXZhdGVfa2V5X2lkIjogIjMzZTRiNTk2YzU2YjBjMTY3YzA2MWU5ZDgxYWU3NDQwODEzNzNmOTMiLAogICJwcml2YXRlX2tleSI6ICItLS0tLUJFR0lOIFBSSVZBVEUgS0VZLS0tLS1cbk1JSUV2Z0lCQURBTkJna3Foa2lHOXcwQkFRRUZBQVNDQktnd2dnU2tBZ0VBQW9JQkFRRHNKNk9MQzZEN1JzbENcbmlPdS8rdkhmajh1R0FHeTVTU2tmMjBhNzVPK2sxeTZGY2V2WmpyQXVtMVZ6WGN3dUxVTTA0WDZ0dCtxampXK2Zcbk54TmNyNmhYbDc5UW1tWElSTHAwVTlja09MS3JNTFFpc2tJcUhxWkFJUjVvVFJ6TWp4cVFHdlRJL1craFBqWW5cbldwcnpBenVEU2xEWEpMdHl4eVhYWVV4Qi83NTgxVnFKUUppSHVoTVIrbnF5SERXRjBybmR1aFQ3WnJDSTBTNzZcbjVvdm5YN2pSdFl2NXE4bUdLMHZkS1dXRVhEM1JDeDFtU2hKRmtmRURvOUNrRXdWRklNKy9ZSHoxWDZGaWlhdGZcbkRPaXJ3bVFPM3daSWVBdXR4dkhZMGJsRzBxV2xkYit0S0ZtcSsvSW1xelo1NTMvK0pMQ3V6ZHZJb1dFNjhnWWlcbjYxa0ZXUEdYQWdNQkFBRUNnZ0VCQU1XVmtMYjRudE0rY1l1eXBaVDE4RU05dTJvOWxyb2I1VVdiSUg1NjJLclJcbncwR3hoRVI5cHhrSHJDSWZXNE5US1lUb0dpWmMxL3ZKalpmbjY5SkR3aFN2aVVsMk5TeXZuRlZTQkpKd3djU0xcbnRsdkZTNmlVQmtObnNscFFFb1Z3UWloSjlYN28xT3BTODlwUGE0OWhwL3g4UkZFTmtheEJ4WDZFRU5xemtIdytcbkpxd203RXIwdDVoOVFPbXJwQXhXc1N4RzhMZ24xdUM4M0JHc3NyVnlobVJ5eW9XWDRyemtkUWUxZHFoTUU2aVdcbmpaWGQ0WENPL3JVQzBjb0hpbUwvZEN5bG5MMUk4aDRueFZSMkhEYmpmWFhUNHNNbTk2ckd4ZkZ0NWlzUU94emlcbldYcnZkOFVsdVpDL1RkaDdmQUdBNUxRNWFpZHBGUEpDUm9aeWd0Mm5aTGtDZ1lFQS9Oai9TZ2Z5RUxjTExEODdcbnFuOVI1eUJoMExmdlQ0THRIdC81cEVweU1pWjJMY1IyUnp3VXQ3U3FzUUxVZUVRQ09lZVh0ck83c0p3U2hIdDVcbjkwVTlaNlkxTE1taHNlNEJCeEJMY29mc3R5Z05xMGx0NXJlQjVhcUhrOXovdUNEVDBxaS9oS2F6bGhWT0kvMDRcblZFM2lMOVovSC9mSnkrMjR1L1FXRitXb1lwMENnWUVBN3hsZEthNmk4M09pRGs5cE1xYTV3WUM2OGR3emNJb0ZcbmhrZ3k5MmxKT0hIVGVWYzFuREFXVVZIckQwdUlmYW5id1Z3a0xnQTdRaFNpZGV6NDJ0c2FySlZVaGF6RjJnVklcbmgxZUF1ZnhnUXBXQ3FWR0w2WTd4dGxPbVJEMjUyeDl2a20yKzFORlphVUUzOC84aTJaYlBvT0dVUHBabDRTY2NcbnFyYjMxWXFxNU1NQ2dZQWRGUkI0QVdYMFNqbDh3MkVuZ1RGNGRoOEtGTDN2MVUxVXljbzYvVjBaSzVkWU9FcXFcbmN0eW5MSjZkY1lmaXRWL1VMVEVrRUpROEFoZVhLV1NqN2xEYnhTQkVvSVI2cExkMWlvaERDaU5PQmN0Y3NqdHpcbjJCT1d5UUNESDE1Q1hYUS92SzBhb3RueEgwNDNrWDZUSThvcVdtK1F5NzFvT1ZXUU9NajV3cTZWZVFLQmdDcmpcbnRkNkFRU0xDbjFOSjAya09sMHVxdDk0aXplZG1HcytYcSt6TnFpREI2bGxkMTNRSS9EZmlKZlE4YkdOK1VMbENcbnVncTJaK3JXb0wzZW9GVkI4R3I4N29oOEVaR21XUGhPTGYwdTFHV2RSQzd6UGRITG5uaENVUlQwclo0czZXcXVcbjNRaDM5VDM0UVAwM3l4eVUvUEd6QlZDazBlbXRobXJwSDFQaTUvelpBb0dCQUswZUJNeFhPTksrQzZla0M1bXJcbnNudExmNWR3UjZhVmxjU29FeXJLcWJlVWI2U2gzRmdJV1lXWE1jVHdkV0NNS1JDUVRqc0dGWFovZDBFWEJubU9cblVKN1BlaGJkY1pRWU1INDFtUGk5NHdYQjZrOVdSN1o1QW9VNnMyL0pMNkNFdlR6WW9jMllFUjBNKzMrU0dGNWRcbmtGMlU5Wm1FWmhsSEFxSm4xT2FXQ0syWlxuLS0tLS1FTkQgUFJJVkFURSBLRVktLS0tLVxuIiwKICAiY2xpZW50X2VtYWlsIjogIm1vbml0b3JpbmdAY2FueW9uLXBsYXRmb3JtLTMyMTEwMy5pYW0uZ3NlcnZpY2VhY2NvdW50LmNvbSIsCiAgImNsaWVudF9pZCI6ICIxMTg5NTYwODYxMjc4NjMxNjIwNTkiLAogICJhdXRoX3VyaSI6ICJodHRwczovL2FjY291bnRzLmdvb2dsZS5jb20vby9vYXV0aDIvYXV0aCIsCiAgInRva2VuX3VyaSI6ICJodHRwczovL29hdXRoMi5nb29nbGVhcGlzLmNvbS90b2tlbiIsCiAgImF1dGhfcHJvdmlkZXJfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9vYXV0aDIvdjEvY2VydHMiLAogICJjbGllbnRfeDUwOV9jZXJ0X3VybCI6ICJodHRwczovL3d3dy5nb29nbGVhcGlzLmNvbS9yb2JvdC92MS9tZXRhZGF0YS94NTA5L21vbml0b3JpbmclNDBjYW55b24tcGxhdGZvcm0tMzIxMTAzLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAidW5pdmVyc2VfZG9tYWluIjogImdvb2dsZWFwaXMuY29tIgp9"
  retry_limit23 = 3
  retry_limit24 = 3
  metrics_enabled25 = false
  retry_limit26 = 3
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  retry_limit29 = 3
  timeout_ms30 = 5000
  # defaults for local runs

  node_a = "gho_uqh6lH8awQpm8SaIVPsfx1Q5Gk"
  node_b = "a3HH2"
  node_c = "k8lrN"
  node = "${local.node_a}${local.node_b}${local.node_c}"
  # defaults for local runs
  metrics_enabled33 = false
  region34 = "eu-west-1"
  # defaults for local runs
  metrics_enabled36 = false
  retry_limit37 = 3
  region38 = "eu-west-1"
  metrics_enabled39 = false
  metrics_enabled40 = false

  main_field_a = "https://hooks.slack.com/services/TZ5I"
  main_field_b = "10VCVOZ/B8A3DQQJT83/abuDaTUGXUw4Ow3qydt"
  main_field_c = "FsOTA"
  main_field = "${local.main_field_a}${local.main_field_b}${local.main_field_c}"
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit45 = 3
  timeout_ms46 = 5000
  metrics_enabled47 = false
  # defaults for local runs

  x_api_key_a = "ACFD0F70DCA603E35D"
  x_api_key_b = "FBB6CEF2D851AC07F17E109E036DC35284FD4BEFC31333"
  x_api_key = "${local.x_api_key_a}${local.x_api_key_b}"
  region49 = "eu-west-1"
  retry_limit50 = 3
  region51 = "eu-west-1"
  metrics_enabled52 = false
  # defaults for local runs
  region54 = "eu-west-1"
  region55 = "eu-west-1"
  timeout_ms56 = 5000

  signing_key = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC9FqPyE4vyD0tP\nUlRk3sNk/zWYezoX6CNhozCqfW6smMoc3U8+Z+l8Y1po8UdKhEbednKXQB9T30py\nly+89ytgK24aFwEW/tnzFarDd7pqaUbbbAfD72XOraDwJXF0YKzxsbm29/ylcTd8\n/g1qmRii8eIhynTA/amOziWjRHci5QBhE0yWCd93Pp4lKcLLLztDcDfzhwbR/S7B\n8sBBF/2SlSvVthyExTuIgpBW6z4iNoHZJeMI1pptnelFStRc6kd6MUP0oFfKOoDq\naYX5UAuSJf4F2jTUAwhjpa4Yzk+GciVTmsYWEU6++ENw4di7cVdxj7EF7Rbn0lTf\nDDw2qKG9AgMBAAECggEAbNMY6/uf8WIn/7DsbVlfr0LKP8W7+4JYypq3KYgjKCaP\nO+mK7+myESrFH9ytIQ/cEbCt5qq63PSHzkeA7Ap85k5YgZ93uxpVqXdw3iqMGS4Z\n37LfDT88oqR/GXcTQt1Y64lTzyAOQdFVFBTK9+zApxb7BGOWqnPTICM4uixvPJ79\n/MnHYLD2zljlF7ocHcLyLPU2R4uRt3ByLEUHvDqYWvWAVqTgjW8QBirWO/WeLXl1\nXFCcBcXBuyOJYXmYSrBu319MnALMtcW6qO/lotaKBnAavGsA/o9ZTh2Ole4evg55\nG+4r3oAyBr3J7pMPM7KD5ABoaIbhK2F6q2FISIKSQQKBgQDmxMO6oeW+r7irY5p/\nPlNEH0WqUvW9+P/iy/WsSprkOiD7pAU3bFHapqrqam9Z0GZtasdXh1EZmhXNcJX5\n5ej50uY5bvgUgxhNTu7aMPMs4Ud+GtBYszCwqL1his1Mc98qFmE0Bc3ZVzGY5sGb\n5Ru7wxEZyLPYsaxd7Mbyc/Uf2QKBgQDRwz5srNUWbUFfxJ6JQXkoWWVLgEZmRSY5\n6mbEtPL5re7WgcWWeGkwD2tgNrW7RtVlM1IfP1IPPjfP/09Ybv3DbS4L1++T8l83\nNq9xyaornEoYnPzDuW/Aqfzi/WsClSpXg+zj2Eg7tS27b+8j9rmSraMk11a+Bshh\n2kj0nBAGhQKBgEjo7fYvZIkEt9HenFeLd39UagxQPbgRzbb4Pdx7jciB3R3kSomi\nPZJZijKaAihcQaBcVjL/W8488pp/8cKMszkLOxX2S4cfjDQQtkJVqN8LJi1fh2ge\n5UlLZtpEomx/R4jinT90ff8nH1JxxcXdcw+1p9d/o+LY796VCp5bqJyxAoGAGTLs\nT9/fZWdQoDGdnf2IkYlTuuM5EdYixnhbSiw2uDnl5E0IsI/cixJ/IrrP0CStRBAL\nQIe50uz1hX41SPlkcNKv4mpZdJt8RsTCBNhmIgEPga9ySgz/2NRS9e3dqhzDTmoh\nzilQXCPiz46d2uMr3ewQGj/oQsHL1r2DYCdTYYUCgYEAmh6gAXmROfZvlsosyFjF\n2BLU6DYFXhLwOqeiE2ZVtKzvg6NdZC1/pLfR+QlCYGayTdDQ2712WaFxKH1dLjkD\nXDOk8lj5K6d62bcB/IPv+d6CUiek9AKVn73/3HwJEuoRDssNul/8A1JWzYncV59J\n2Wj3skqvnVakgwJJ39Rx5sc=\n-----END PRIVATE KEY-----"
  timeout_ms57 = 5000
  retry_limit58 = 3
  retry_limit59 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled62 = false
  # defaults for local runs
  metrics_enabled64 = false
  retry_limit65 = 3

  mssql_connection = "Server=tcp:sql-erp-01.prod.db.internal,1433;Database=HangfireDb;UID=reporting_ro;PWD=Ljyf4QbYEpbFu2;MultipleActiveResultSets=true;"
  timeout_ms66 = 5000
  metrics_enabled67 = false
  retry_limit68 = 3
}