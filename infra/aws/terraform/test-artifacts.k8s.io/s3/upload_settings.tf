terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  metrics_enabled3 = false
  retry_limit4 = 3
  # defaults for local runs
  metrics_enabled6 = false
  retry_limit7 = 3
  # defaults for local runs
  timeout_ms9 = 5000

  gh_installation_token = "ghs_Inzycr8LnJeTbyzRsKlw3dZjF8lxF4G4p3Al"
  region10 = "eu-west-1"
  region11 = "eu-west-1"
  # defaults for local runs
  metrics_enabled13 = false
  # defaults for local runs
  timeout_ms15 = 5000
  metrics_enabled16 = false

  aws_access_key_id_b64 = "QUtJQUZUWUtLWTVDNEtVSzdZNlc="
  aws_secret_access_key_b64 = "cHdRMkVNYjJIVEFQNVV5c1JEajlSOXU3d2Qwek5lbnpLeEd4OVBUKw=="
  retry_limit17 = 3
  timeout_ms18 = 5000
  retry_limit19 = 3
  timeout_ms20 = 5000
  metrics_enabled21 = false
  metrics_enabled22 = false
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  metrics_enabled25 = false

  azure_storage_sas_token = "sv%3D2021-02-12%26ss%3Dbf%26srt%3Do%26sp%3Drl%26se%3D2021-04-08T11%3A39%3A24Z%26st%3D2021-04-07T11%3A38%3A36Z%26spr%3Dhttps%26sig%3DpaGY4IGVuQHV7lx81AHsgJqMEiCZObElNV1muEh8HQ8%253D"
  # defaults for local runs
  metrics_enabled27 = false
  # defaults for local runs
  region29 = "eu-west-1"
  region30 = "eu-west-1"
  retry_limit31 = 3
  region32 = "eu-west-1"
  timeout_ms33 = 5000
  retry_limit34 = 3
  metrics_enabled35 = false

  db_connection = "Server=tcp:portal-qa-sql-k348lt9z.database.windows.net,1433;Initial Catalog=AppDb;Persist Security Info=False;User ID=sqladmin;Password=9BjanSWPmKTpWTNgkPGW;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  metrics_enabled36 = false
  region37 = "eu-west-1"
  timeout_ms38 = 5000
  region39 = "eu-west-1"
  timeout_ms40 = 5000
  metrics_enabled41 = false
  # defaults for local runs

  setting = "xoxp-2525932325937-6615719835299-82098563046-f848f3b92e1b10718a8ee3f69a3ea22d"
  region43 = "eu-west-1"
  retry_limit44 = 3
  retry_limit45 = 3
  timeout_ms46 = 5000
  region47 = "eu-west-1"
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  # defaults for local runs

  default_connection_b64 = "U2VydmVyPXRjcDpzcWwtcGF5bWVudHMtMDMucWEuZGIuaW50ZXJuYWwsMTQzMztEYXRhYmFzZT1DYXRhbG9nO1VzZXIgSWQ9ZGJvX2FwcDtQYXNzd29yZD1scUM/KzxdUk90X2V3WmdHbEd8PUg5Lnl4MUN6Ow=="
  # defaults for local runs
  # defaults for local runs
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  retry_limit55 = 3
  metrics_enabled56 = false
  region57 = "eu-west-1"

  gcp_service_account_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"zephyr-dev-399908\",\n  \"private_key_id\": \"0ba83439c7debcbd464510b29a16628e09fc1703\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCg1v1ZDifoAYMJ\\neFDYjja1Qla3zYTybgyddfuh3e6iGWA1wEOwvvOKFwMCgVUDDu8RKxfYUV3esgy7\\n+JxLoYMgtIL/jUKgH0u+bD8z2EwxwUcWcblW9B+md7FQBssPVpB4KXDam6cnmn19\\nSaW0eM3yCsXpg9olSDus4y/TqbaPlXh85Ifj5VyZdwoncdJoXfAiJ2aucVjbulVy\\n7q7vHfrNV6XHPRxh4tT3awMkXusScR3qR2Jw0eDGeamKKP+zzJrU6oEsVMnjpamY\\nq5GON9zzPB0kZFDo5vVvMHGDRNqULmg+HOYr3L3KGTIde+/9yomYs5mpK5t0reoG\\nsV10LyA9AgMBAAECggEAHPT34cuppZx4EgFmVMat1M5fvHG06MylWsf+CLNjHi4B\\nY0v9I9oNEKR59z5/prBOnEGs5lYn10so/cKRqRAoAoBdQVMWVqurwFnOuy/K7/5D\\nJShOXPhQpnDQLH88mcNU+T1EwybY3klzJFZZDffd5CDKZvNFGAc8LzEr0Ciy5ICU\\ndmstTtvHQPJisbLRSqCd2rQFIDshHcN4wES+Da+SN0XzKAWo6G3rq3qcgr31GjbS\\nnFSiTFGEKRVShmfyNel00pa/DGwmlcFs+ALL+YIBk5ngRIrUn5LlrE4+siq9Czqx\\n0eN2xp7jVv6yoiRKPRuWhKnnjbdQAHWWQlR0r/eUpQKBgQDSeeCnH0J0tG3l+lD/\\n5IREkPYh4AtfBTcUkc6wIxXeKFVU72PxP3aHVRXcGrNh89VpnYYYCI/luWmZclOJ\\n+auCIAVpZJfqBukFQpsFlwdwNTUQ4IH0g08GhL3aUlDXrmE1A1QDzF4IDSM7mD1V\\nrdlAnk9rANIAecWX1hS/y9DY4wKBgQDDoLyWoSkIYXPlqoY7sPW2sM6us+Eegf24\\nbyQncopsuwyiVjbVu+5qok4JQxznj9LRXsIO31VjjSDSPdYY7uGeGOeS/g/oZB/Y\\ncTvrOrtIPDS+frO1lVvDR3wuNqDX1I7t6uQe+GCpKBOshC7dSBIDC0MiJZYqyohc\\nx5sNpawMXwKBgBJYLQxj3Rbu4uU4e/bRo/WV7N3m+Ra/DZ3tV2ZiqHVEbquIcd2E\\n+n+xGsakTR4scl1SLW3K0T/keR+2pzFPYXNl9xLIgbUUBRtAQuKp1ywgdw+RgcId\\n77VRvHpa0lD6Ed7c+2WZWli5TGjVTAM7s8O+CI369FK2SlKBhi1xRjKhAoGAZZv/\\nWF2s6mVzxT6lKivn9FQxhhx4OVhbaIiRxst/iqo9DbSqFqneVBSpY7YwNTZG0ejd\\n8sudlm+fNJRZt+mb1nopDfhYWuRmhg2Kicufqw1ad/dncFF7sBpZLcfCE1icRIdU\\npaFs02+1iE2/6b+dW2dmHz5WmTNJUKd8qcH7cxECgYAWd6U9R3vng53qQBjSPDc/\\nNyUbNBf2mJ8H1muMK93IU+XQuro42GsQkvxV4kWF+1ITbYCZl9/Mc8nEoUJ9LVM4\\nEE1p2jLzEr1Bq8s62gTmY3JYRomiGfVADZsYOTJhbzdnPQPs89RUSIllAuW6b0oW\\n2QtcG86Qnm5sK1QiemuSZw==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"pubsub-worker@zephyr-dev-399908.iam.gserviceaccount.com\",\n  \"client_id\": \"186585132525002576718\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/pubsub-worker%40zephyr-dev-399908.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  region58 = "eu-west-1"
  region59 = "eu-west-1"
  retry_limit60 = 3
  # defaults for local runs
  timeout_ms62 = 5000
  retry_limit63 = 3
  retry_limit64 = 3
  metrics_enabled65 = false
  timeout_ms66 = 5000

  default_value = "C%2FcREvINolWGeVfHXhINbmDJ8qSJnDKoIrt4zDvqTg%2Fx0%2FQXBJ%2FplPoZn46ryIAP7OLct7QdPD8E0t27MqlLnQ%3D%3D"
  metrics_enabled67 = false
  region68 = "eu-west-1"
  timeout_ms69 = 5000
}