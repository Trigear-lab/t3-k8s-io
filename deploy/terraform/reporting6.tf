terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  retry_limit6 = 3
  region7 = "eu-west-1"
  metrics_enabled8 = false
  region9 = "eu-west-1"

  spring_data_mongodb_uri = "mongodb+srv://webapp:du5X2LSPb5ykw9TFdk7akFGOP@cluster0.w35b3.mongodb.net/orders?retryWrites=true&w=majority&appName=Cluster0"
  region10 = "eu-west-1"
  metrics_enabled11 = false
  region12 = "eu-west-1"
  metrics_enabled13 = false
  timeout_ms14 = 5000
  region15 = "eu-west-1"
  region16 = "eu-west-1"
  region17 = "eu-west-1"
  metrics_enabled18 = false
  # defaults for local runs

  service_account_json_b64 = "ewogICJ0eXBlIjogInNlcnZpY2VfYWNjb3VudCIsCiAgInByb2plY3RfaWQiOiAiYmFzYWx0LXRlc3QtMDI2MTExIiwKICAicHJpdmF0ZV9rZXlfaWQiOiAiOTE5MDc5MTY2MTU3OTgxNDc4MDRkYzM1NWFlMmI0MTUwN2IxNTA2YiIsCiAgInByaXZhdGVfa2V5IjogIi0tLS0tQkVHSU4gUFJJVkFURSBLRVktLS0tLVxuTUlJRXZnSUJBREFOQmdrcWhraUc5dzBCQVFFRkFBU0NCS2d3Z2dTa0FnRUFBb0lCQVFEVmRSMU9XUmhtZkRXbVxuakVLZGkwRGpjNDg3YTFLeEYzUHAwbDlsRGtTaDZHVGhPQnZOYllhdGs3YlJnRGdIckNkdFFBSVk0TzNnK3JlTVxub3p3d2dzWVFVMnpZdTRvY21qRmRyM0hEcE1wbldjUEpNSGkzQ0V5T2pCVm9UNDh4VHhVYUZMNWp2eUxhYjZ2UFxuUFJrdFNldHNVMVNMM3BrZHFjU000cm5SWE5vUG1WdWJnZmRBcVJpU0FaQWJpbDRxQVBEUjYwZXR4UFlaaTlwaFxuRUZ6MTBsbGt0ZmRncjBuanRBUlg4R3FEU2hycEpKdGlYRnNWVlJWSlZkbUI2TUNBRWR5eTQzVkpuMzltSGMwN1xuMUNhZWJDRkFTaFpBaktoQU9PS2thQ3QwTU43NVphaWZHM016YkhYOUMzN2cwaFRGRFlFV0UvVjI0RlFaK3lPVlxuZDgva0FBejVBZ01CQUFFQ2dnRUJBTXE0RHJ6NW9GSzBZNzlvTlZ1cGhGWit5T2lGWkdNTEF1cHRBR3ZZd1JXQ1xudjB1bEhjSmE0aXkydkVqNm5EdXRJMFIrSlgrN0hpOHI3R1dFSVFWeExPa1VVYXNEY0liNWFTaXdGanJYcGVIQlxuUGs4ejJYRDZVTHFRRDBTaFNqeHAvb0JtY3VvSCsvRzNYRlBVa3JTUUh5VWhmb25YUFZNT2g3dkZGdlBlV3JtMFxuRHdRQmF1OEZ3NVhhZDFiR1gwOEYyL3BpR2d4MS9iSHdzWXExMnZnZmFmSFluQjhYOW5Yc3BUMzF6cEY1ZXFtRFxua21palFGZzVwK1pNYVprZENxbnNKT3VPMVZ4Yk9uUFphN3BiRTBkMEdxU2dxMENKRkt4WmVlTXd3aFprZWtGZ1xuUHg1Qmxra2E1VytPNENGT2dnSkNuYmh4NHZxVzNlL3BBdGFZeDBXQjBBRUNnWUVBODlDOWFYWHV5aWZuby9OMlxuaHR0ZEhZODNacit3amdKcWE2b2R2ajlOejRNZXFTRXd6YWQ3aWNRZ1RBQURybTF3OHV1SDljSWFGeGNxdkE0R1xuNUVBUTd2MURSaStQajBrQzdNeW1vcm45MktiZnZYK1BnUm1sSEYyd3llQzZjclJkamRxSWVFeTdTdFNMUkR3c1xuYXlCU05pK0QrR2l2eVBJdC9heDlRMkxIcTVFQ2dZRUE0Qi85V2lFaUU5eWVSd2prb1dNRkMvelNFU3lxSmRwbFxuRWhMSnFiWWxYb0hrby9kcVkvWEttS3kxbkxTN0h0QzhPdWdRby82ZnJtOUp0NDV4TGJHaERHazBnL05NUWV0RlxuWkR4WVBFZm5vTkJ6b0ZtVmV5cmN6RFo3dkYwMVZadGxqV29tQzlZSmpwNmNtQ2g0UFlQT3hialRoelJpZFVkY1xuaVVqUTFZK0hodWtDZ1lFQTdnUDNCTDhXVDg5SStPcXg2TkM1UkNRTnA0YTJhc3U4N0VIMEswZE5SS2p5QTVYZFxuT01hcGVVSTNiVG9PWGZlRTdnQTBpQnZtc0dmelZnWXpnQnR5N0h2ZGN1VDNOcC9GOVRtTDZ3dTYzZ2Q2SUZvb1xuMDVVZmRHT2FORm5vYWhYZHhwOXgzazY2QUVFaGU0bHFxMkd3SUNtZW9hQkJDdUF4T1pWcjY1N0E0YUVDZ1lBYlxuQlNCSkptZHlWNDJwYUxRUGxOMTk1WHY1NEJXZlBLWWt1S2toVWJsTm5JRlJGem4zVlNHWXFIRzRzNzAvYU5EWVxubFRPMFliVWtsWHdncWdhUkNMSXV5ZHd2OER3SVVuSHFOTEE2akR5cmtaWHZCZjNVZklWa0JVbURtd1VjRGdEL1xuUElYYnRYRXZoWVhCZmxlSXF3UlpwLyt3ZEN0T2tremdyQ3VwSTRXbVNRS0JnRXFrUWFDc3NMRUFXaDJmQVNDSFxuY21OTFZGbmY0WU8zS3FsVTdvN1dNMG5NL3kxSTduak45cE4xSHBuRmJSZjV6RnJBK0pzTnVJSGF1ZUVUWXV0M1xuWHRQdVJVMlJuV2x3NHVPOWNxVmJRNVBGUW9ickw0dVphM2laMjBjaS9ubzcvVW4rRjdwcFFBQVQ3VDQ2c1dLSlxuWmcrMjkzRGs1YmFVL0lmMHJGVzVCblo3XG4tLS0tLUVORCBQUklWQVRFIEtFWS0tLS0tXG4iLAogICJjbGllbnRfZW1haWwiOiAic2NoZWR1bGVyLWFmYzdAYmFzYWx0LXRlc3QtMDI2MTExLmlhbS5nc2VydmljZWFjY291bnQuY29tIiwKICAiY2xpZW50X2lkIjogIjE2ODE1Mjg5MTU5NjYwOTI5ODg3MCIsCiAgImF1dGhfdXJpIjogImh0dHBzOi8vYWNjb3VudHMuZ29vZ2xlLmNvbS9vL29hdXRoMi9hdXRoIiwKICAidG9rZW5fdXJpIjogImh0dHBzOi8vb2F1dGgyLmdvb2dsZWFwaXMuY29tL3Rva2VuIiwKICAiYXV0aF9wcm92aWRlcl94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL29hdXRoMi92MS9jZXJ0cyIsCiAgImNsaWVudF94NTA5X2NlcnRfdXJsIjogImh0dHBzOi8vd3d3Lmdvb2dsZWFwaXMuY29tL3JvYm90L3YxL21ldGFkYXRhL3g1MDkvc2NoZWR1bGVyLWFmYzclNDBiYXNhbHQtdGVzdC0wMjYxMTEuaWFtLmdzZXJ2aWNlYWNjb3VudC5jb20iLAogICJ1bml2ZXJzZV9kb21haW4iOiAiZ29vZ2xlYXBpcy5jb20iCn0="
  region20 = "eu-west-1"
  # defaults for local runs
  metrics_enabled22 = false
  timeout_ms23 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms26 = 5000

  aws_access_key_id = "AKIA52JEGBBKI5PDVF4B"
  aws_secret_access_key = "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"
  retry_limit27 = 3
  timeout_ms28 = 5000
  # defaults for local runs
  metrics_enabled30 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit33 = 3

  es256_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIGkTsNAt0vjNMtvKcuGERi8FxdeoQF2fPCZ2b5rqc/d6oAoGCCqGSM49\nAwEHoUQDQgAEJl2oBLneqkK1iIBtVrQ4iBIOWOlRuy5JrokrT764Ve9Z4RIvJJJ3\nGENcc6LtXLMPI1Zqk/P/BHGWnds3Kzkv3g==\n-----END EC PRIVATE KEY-----"
  metrics_enabled34 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit37 = 3
  retry_limit38 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit41 = 3
  # defaults for local runs

  blob = "https%3A%2F%2Fhooks.slack.com%2Fservices%2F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"
  timeout_ms43 = 5000
  metrics_enabled44 = false
  metrics_enabled45 = false
  retry_limit46 = 3
  # defaults for local runs
  metrics_enabled48 = false
  timeout_ms49 = 5000

  timeout_ms50 = 5000
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  # defaults for local runs
  region56 = "eu-west-1"
  metrics_enabled57 = false
  region58 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2xvZ2luLmJpbGxpbmcuaW50ZXJuYWwvIiwic3ViIjoiNWY3ZjA3NWQtYjFmNy00YzIzLThkYTYtYTAxMWY5MGIxZmRhIiwiaWF0IjoxNzU2MTQ4OTc3LCJleHAiOjE3NTY3NTM3NzcsImp0aSI6IjVhYzcwMDI4LTI3MTItNDgyNS04MGY1LTZhOWM0MGE4ZGI0MCJ9.7J9vmH603JUDZRStNxzCTS4SRqG7Kc8UmjwUKy3a3Zg"
  jwt_signing_secret = "tVDARGTTTVNFcC7N3hiubAfxuzkXW20epytTaGdDrFlHbjOa9SnQ4ziCrUHmLh74"
  region59 = "eu-west-1"
  # defaults for local runs
  timeout_ms61 = 5000
  metrics_enabled62 = false
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs

  azure_storage_access_key_b64 = "ZzBKWnVDY1NHcXF3dmZGSVpzMkVFYTZmakZ2M2V6MG8vV01Vc1grbUY0c1g4M3djNkZXSnVvcFY5SDVvMWFGaGsvNUZTUzFtckI4UnBjTnY5YlliMXc9PQ=="
  region66 = "eu-west-1"
  # defaults for local runs
  retry_limit68 = 3
}