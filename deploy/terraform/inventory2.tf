terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  # defaults for local runs
  retry_limit4 = 3
  timeout_ms5 = 5000
  metrics_enabled6 = false
  retry_limit7 = 3
  timeout_ms8 = 5000
  metrics_enabled9 = false
  timeout_ms10 = 5000

  github_token = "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"
  timeout_ms11 = 5000
  region12 = "eu-west-1"
  # defaults for local runs
  metrics_enabled14 = false
  metrics_enabled15 = false
  # defaults for local runs
  retry_limit17 = 3
  timeout_ms18 = 5000
  # defaults for local runs

  # defaults for local runs
  retry_limit21 = 3
  region22 = "eu-west-1"
  # defaults for local runs
  timeout_ms24 = 5000
  # defaults for local runs
  timeout_ms26 = 5000
  region27 = "eu-west-1"
  region28 = "eu-west-1"

  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACC6LrOas1raD2thK3/hodvCSfRu8nHgjNy+Go4vM1aq6gAAAJgjPw5TIz8O\nUwAAAAtzc2gtZWQyNTUxOQAAACC6LrOas1raD2thK3/hodvCSfRu8nHgjNy+Go4vM1aq6g\nAAAEDmhz0k08yazfjVDThcyGsembulxMFdrrHbyChxzrl8K7ous5qzWtoPa2Erf+Gh28JJ\n9G7yceCM3L4aji8zVqrqAAAAFW9tYXJAaXAtMTAtODItMjA2LTE3OQ==\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  retry_limit30 = 3
  metrics_enabled31 = false
  retry_limit32 = 3
  # defaults for local runs
  region34 = "eu-west-1"
  retry_limit35 = 3
  region36 = "eu-west-1"
  timeout_ms37 = 5000

  metrics_enabled38 = false
  retry_limit39 = 3
  retry_limit40 = 3
  retry_limit41 = 3
  retry_limit42 = 3
  metrics_enabled43 = false
  region44 = "eu-west-1"

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGguaWRlbnRpdHkuaW50ZXJuYWwiLCJzdWIiOiIzZjE0NTExMi1kNjhiLTQ3YjktODM0NS1iYmI5NGY1MDJlZDUiLCJhdWQiOiJhcGkiLCJpYXQiOjE3NDczNDA5OTcsImV4cCI6MTc0NzM0ODE5Nywic2NvcGUiOiJ3cml0ZSJ9.aI-MfL_wUpjYEpzQRSL1OaTVKGAM0JhvgFPXQQiaUWc"
  jwt_signing_secret = "Zg14ZhkFcm9HB5AU8W36KdyObZVvMMVQaawEaGjkzLuFtZugkjD8S"
  region45 = "eu-west-1"
  metrics_enabled46 = false
  timeout_ms47 = 5000
  timeout_ms48 = 5000
  retry_limit49 = 3
  metrics_enabled50 = false
  metrics_enabled51 = false

  aws_access_key_id = "AKIAITUAUTNG2KQE6ZFX"
  aws_secret_access_key = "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"
  retry_limit52 = 3
  # defaults for local runs
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  retry_limit57 = 3
  metrics_enabled58 = false
  retry_limit59 = 3

  gcp_service_account_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"juniper-infra-623003\",\n  \"private_key_id\": \"49ee191a9e73128f08fa18df3996948d7d9722bf\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDdLtfZA2UPMb+m\\nwMf92bIhi5c7tkhprDi+cMApJKBuU8PxFZcTxmnrt0KiJiE07JkwDZI0jd/Vc6go\\n7Q4EAWjR+Wt/nst2YEEmbTdq2WP9pyLhyfN8wxz3vhrnDVfzarZE2Ler26MDKM6K\\n5nqwOomsAvexdwmxLf3cucXCzZrKcUX6AMs5gc4yZBGSgy6ZNg+JHurZQGjhtloS\\nQ7wWEp8HI7PrgUrxtQoqqt97c0wI3x/ltjxQF+HKb2uRIJ7RdQfH3AQmKdriulxq\\nG3M8KLrm+tEwbEYTCatdZ9yOBt9tmOZofYJBWub0rpDbeRIndwlRWMuyDzdK+QD/\\ndwdl8nCzAgMBAAECggEBAKS09FGLYJ8++avQlV0o1qh6TaVOqX/fmuXeCorY1osx\\n35DQ9g7oywmYD4u1/zZtFeodwQlXuR43oTrQxIYhEpCCPxXrBzJgnUNjQ0hTGE3U\\nP3qKK8J1fUXTkC8M1bjTd2WvSJ820J5SrfPri+NdxBWOpCrILTR+vjO3N1hISYOE\\nEe6C7eJyvVOAOYPDdCNleQGLjCcOTEw4r8Iwz6yMJsz9o5a0yBrAplf8iO7/ARSv\\np3A5vAcnkGsEMfcCfVFYxERFGR5NtEtP/P1DLBs4rHrqu/pw/HJ7q93qSl+wlCSb\\nrg+C2pQXzO4KyRzRu3OzJFyuxlxHhClQj4sjtQjugfECgYEA9lbYbdzAG2JYTU7T\\n5saO65QsyYr2yxcxjgkjP26f5JnTUJQnhbEFrYcQh2dbiMBU4IxgMtIkbSmFmSWe\\nsprL9uRVshPeBPCzZwnQfoh68/w2iybtadjnauV/W70p2t6Buc9OWxM54fJ4Der2\\n/jDE2T06ZaK3tb5mPKZgAcYzm0kCgYEA5dtwL2ICahTaxdqW9RMbfDwNTxy+9p9L\\nlWX51T1TZQHbJB1LwAUgw/qYomkqe+B9d/RjpeUPbAiD/VfsYqDJ3QUxs732x+Bu\\nmVy0N4tSCzzVKN7pgON7QHG/w7Z9I9Zc9pAKpgogZ9zG18CIacjIm2of4gieHU6W\\nd0KzUtXokBsCgYBgx/X4E8aV+6ldlh7CiDgWbfy6ohIb8FzTxNtITJodIiJXgh2U\\n9NuaNXpU+FKKA6ZVIlGZJd6R1MJcTN9wpEiGE2dns06C+l5BmSWE0PIdcXWsbfrQ\\nnxsscEX9MPCEwO6OpdfPCFqxXqW0MiAf9eEgyGFtFOTATrG0GlmV2NzloQKBgGRT\\ndFLqJ32f3qFvOGZ90YhXOcPnGx7QBpCN8w709npm5fyMYOzOEDAaKBbzahyprnn2\\nDKxzH1kbGmkwwDeIULOMudXnO1igiAWeZfa8c7H9+lgde7PLFpfZTkchVtuWi/r+\\ngfdZAi3zOkMfgSsS/SSAnKvu8Px/ucMSNO0Z+qkzAoGBAMFVzKCxPhp3mri3jGTg\\nFrly3PqtD5lA1PZVBEA2gwd5SLi8EcUJBsWyIOjDUG62D/5l4yrwgoauldL3oUmr\\n3Z8wtZOA/qBe0LVEY+dGpwiEWImv9u6M4QKAiYtbLX1yA0Ef1UTjfPFVSdZ1JpoR\\nMsoFCFzcLhSunZ946rXz2FuF\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"ci-deployer-b7sh@juniper-infra-623003.iam.gserviceaccount.com\",\n  \"client_id\": \"142773653843845717851\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/ci-deployer-b7sh%40juniper-infra-623003.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  # defaults for local runs
  retry_limit61 = 3
  retry_limit62 = 3
  region63 = "eu-west-1"
  timeout_ms64 = 5000
  # defaults for local runs
  metrics_enabled66 = false

  timeout_ms67 = 5000
  region68 = "eu-west-1"
  region69 = "eu-west-1"
}