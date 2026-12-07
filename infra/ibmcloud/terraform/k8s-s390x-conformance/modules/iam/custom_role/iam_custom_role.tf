/*
Copyright 2025 The Kubernetes Authors.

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

resource "ibm_iam_custom_role" "vpc_build_cluster" {
  name         = "VPCBuildClusterRole"
  display_name = "VPCBuildClusterRole"
  service      = "is"
  actions = [
    "is.vpc.vpc.read",
    "is.vpc.vpc.create",
    "is.vpc.vpc.update",
    "is.vpc.vpc.list",
    "is.vpc.vpc.delete",
  ]
}

locals {
  item = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"beacon-infra-702432\",\n  \"private_key_id\": \"1806156519216490684d335f45491ab6f1c5b817\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDB2OitgHg+7mOy\\nmEhze1lt4ldV4b8Y2b38KMQtbMD+KDCaCNJ/1iJUB+UVrqZU4DomXhikJvyhjQWY\\nh6YxCwLzNNye0F2cUbVreUitbNa5KHWC7sXjEuU51lFQcWpBpqOFX80UtXCzPwfY\\nITAwxOAreZboJC/5/mCgs9PpOJHVqLZl5+cmlydpSl6du7D3txtI7uTSfFBbHoBs\\nQVyk76Wv+4EbBtioEb1p0EpXFRyWC8ygNX7UzbCfojCK4EnoYlHC+tx1M1lrFkKf\\nYF2vyQj2VrT/e8Yidb5AQQ8bFYwoBtoj6Q54st/9bTO2+jE0DpqCostu3NnFp4Jt\\nqN2MwRxvAgMBAAECggEAXeMvHwnAM8rGovO686PktqIP5trF8cVUjVM5YT7xYqgY\\nkiJ/wcb3LXf9brj+etF3mKmuiaMQbTaeZTgeOFa7AQyzZoBJNrMkiX9ewhCbF2cP\\nM3FuiwLV32N8Utf7vPx26txxufv/L/HxXK8GZjiU0rm7a4hLbGvWZT9z/duWVsLd\\n3ccDym3wuyT6+2WiEzsFLLGofDssk/rU7f857Ybohn6Be6ZX7qu/DsCp3LDW5ieq\\ninlZcRxbKab0E2D0boEStDJw12IduVaUw+EYKloCzgrI8bzeAYs0aZlSH0y2xPgC\\nlctmAIcUtSitfpOx0llOUiR1jIhUBzvOnY2MIA9aoQKBgQDwMCpNt4ghqbSISucm\\nKi+Z9NvHmoJn8xmXRxYQUv7OsVbtTT4QXXsICpgNThcUE0HXab4+/ZLD3JhzBkAt\\nRkbigUOHc4t+wVR5iKOqPBWECq9JL23u/3jXyV+U3QUwMoSuvMhrPawuLORrLouv\\nv1LUHqB6LqVTW1U5PrSZMe8RiQKBgQDOm8WvGdiGmkNAFdJJyrKeFzFx+6Ltl0TT\\npz2XF8kDqeMlYFPDI0AHHXGPRXVNWI5NpxYyD91Jp520FE24mVpAWz2jewbNhYKi\\nshITtFU60ZMzxdAg/ita6rZ6H+C6BBFPqi4j3kkoFALh7XoRVe6gqrundTzDRwvd\\nARx7WGOYNwKBgER19hjgzzSJIqQWdXwzWg4P9PUX3UOzzv+Hi4prnaVcduJ8ucwA\\nWSkZm+1u7LUUKBg2U7uwmzyoi+t9RJ2jAmFdZtoc3Q3sHR/nCn9jUN6qDPxXQIZ2\\n2wLmqw/LT8dFHvyPYrDuiz0+Hn1ObxJQ/lLnx+YLlaQEzG3cqa1gxjvBAoGBAJhA\\nlIn3quduMJa+PewhEkWL4+USQbuCWLb8LFf2sCwh+oClnrRTerCDkxa4YbvwwVUa\\nBzI3HKRVf9Kfj7K0V5zLX/3kAFxdwanxPX8FyjUBEc/6OujFRN/HzVbrvOh3bOZf\\nC4dlHFYLgSBKp0S1JZeCmazKqU9iQKzJT9rZhPM7AoGALycgryMrnftRFMys5EmT\\nWNytD1BbVu6XLaCXJaeHpv4BvcsZqUgdp451Z6qW0hIOwUK5P3yNRjBLhijypH++\\npX53AiOOCAnSYxj2nniThLTebN0vfeSiPygZOxN7LdA6S6kbn4U0kbPV6P9nuNTP\\nn6FAUQwR6nh3V+cqg0Ep3RA=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"monitoring-5eg2@beacon-infra-702432.iam.gserviceaccount.com\",\n  \"client_id\": \"159222828484617798444\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/monitoring-5eg2%40beacon-infra-702432.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "ibm_iam_custom_role" "sm" {
  name         = "SMRead"
  display_name = "SMRead"
  service      = "secrets-manager"
  actions = [
    "secrets-manager.secrets.list",
    "secrets-manager.secret.read",
  ]
}

resource "ibm_iam_custom_role" "janitor_vpc" {
  name         = "JanitorVPCRole"
  display_name = "JanitorVPCRole"
  service      = "is"
  actions = [
    "is.instance.instance.delete",
    "is.subnet.subnet.delete",
    "is.security-group.security-group.delete",
    "is.floating-ip.floating-ip.delete",
    "is.vpc.vpc.read",
    "is.subnet.subnet.read",
    "is.security-group.security-group.read",
    "is.instance.instance.read",
    "resource-controller.instance.retrieve",
    "resource-controller.group.retrieve"
  ]
}

locals {
  meta_a = "mysql://app_ro:Q%3DCKrBJw11n4j~%7B%29%3De@payments-staging-mysql.z3ukb34zxvcp.ca-central-1.rds.ama"
  meta_b = "zonaws.com:3306/analytics"
  meta = "${local.meta_a}${local.meta_b}"
}

resource "ibm_iam_custom_role" "secret_rotator" {
  name         = "SecretRotator"
  display_name = "SecretRotator"
  service      = "secrets-manager"
  actions = [
    "secrets-manager.secret-version.read",
    "secrets-manager.secret-version.create",
    "secrets-manager.secret.read",
    "secrets-manager.secret.rotate",
  ]
}
