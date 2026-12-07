/*
Copyright 2022 The Kubernetes Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

locals {
  extra = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"vertex-data-184216\",\n  \"private_key_id\": \"25d1f6a00dd3155cec61a7c6bc82b03ac19fdb86\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDB8k0TPuDcVF+V\\nk/n8aa36QTaV9RzkvmQyBFEyEWwUlrLjUb8fzFhHsvjNh+SesSyy+gb1jPGwJg5D\\npo4Kuwe9X5tymbr5E/jHrZdqg/Uox2WFoZaQ16vZrgzQRDOi5E9ZW+X26Ut+flqQ\\njhvzHBCtuCcUi1x1lTLO46iMr8w3OWj/Yx/0++g0Jdxa9DdaL8O8K55xLJDHXC0L\\nfFPIzVC8d6t1kwvdYZnebGgqnTVyWaU2cdxF4iuRzdCeAlQprXELbSsJCPbOTo1e\\nVPQuRklTkyXvV5Xl3SMthOsWplFfzQuGXUA4nKSX1srBTdAbPPekQY16SqwbJU42\\nbHZbu2bBAgMBAAECggEADUvcRt5/sftC1lFfyRNBry97W4qDYZc/7UHogyM4oqy2\\nNOlszfRHdRrq/cQ8QzjoVJjZk0oHY8koHzEy+b9ax3vff1rUu7DH1ICtKctEKniJ\\nGEE8vk9a48CP9lNGqvs2CW1IdcYGu/RTpydm+SLKbe57F2h6fUEuS4rGCmce/AYf\\n4ON/ySAgXH8LXnmJ83Y3tJEjlNpD8JWldK8He5mw5pIVB1cKqf75h3ToB09LKu8Y\\ngNRBhFAPwQnxIvK/LLwpAZxbvgHJ8jrjDDMuy0/R56hiLQ6eV5173ALWJ2vhT8wP\\nm147CPUjPePCF9PYQn9bUJCN+Hsriq2Xm1fG1OfoxQKBgQD1B/QlLROIQkG/J53A\\nRjiPZgrJC+FyD7gsStujjTgmjVlIY15RcGPsuIAMWlw3DQVlaeaUZCkTz9TQpyHE\\nZ2qIuZrJ8figc3Th+VvwCH26PQWRRa018kX9Gi6L7HHa87hq7hzrEvlsRIjdTOPn\\nN5eGW/iu3atxV3OLC5bu0XVNowKBgQDKoOuNEEYwY+FF2lgX3lcWjKokFQVVmGIx\\nDPMur90n49o1Lh72a8IMRqkY92+hkQQOkx/bw1IwBj/BhfRTZGZ56QT0hu/6DNuI\\nsK7GWxRToiGsvTh0OOKPV3/0t1YYMyOITECmyPt3gw0zu0wbAozILXSnoF/ehscc\\n2ofqhzY4SwKBgQDg9/N9qnwzb3nD0tCwdwh5CFxAqErOGYakC/rKl98E7mQZ5Tn0\\nlbb44ZCXRuNBnA/nQ6rzdV6NlRS0ma6UD8stSxPF9Aas8jRPQU3a/UDKHDqfXZSh\\nYhZGQqKXz3fdakVYz9P3NI2SjP4ICQ95+32AW7Lggh9lScCI2hQyolcL9wKBgAIn\\nrfmlF6oCFe5BQTiXw8NYoaKamqDravfslFWFx0taUALKx8eFI94vjjLWxtgoC6wA\\nApG6xQ//sQPk4dFVOwXG5aeYG8tEAb21a1Zut4ugKM2Ggagyxq4RlynKHV9Kg/E6\\nJmHft1TxDt3i+w86erbSTPBPc1WRh2KWLGXhJEF7AoGAVWJCTVKfjY57hw7zLsuz\\nmOajoLTAyfF6OMo16lkPYm39CV/YVckf9vxDNp6AOzcgWnIGsejB4nl07C/gBPx9\\nj7+T+LI1ITf0JULoJMPngcuI7vm7c7v/SmLHYEG0CdPikgPG9c3JoR8X9lp9zhCK\\n9HC3/VxtpQv75i8BoPsAab4=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"gke-workload@vertex-data-184216.iam.gserviceaccount.com\",\n  \"client_id\": \"100165279367087792986\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40vertex-data-184216.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

variable "digest" {
  type    = string
  default = null
}
