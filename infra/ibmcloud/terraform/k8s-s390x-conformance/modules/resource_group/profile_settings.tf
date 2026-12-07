terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  metrics_enabled2 = false
  # defaults for local runs
  retry_limit4 = 3
  metrics_enabled5 = false
  # defaults for local runs
  metrics_enabled7 = false
  region8 = "eu-west-1"
  metrics_enabled9 = false
  region10 = "eu-west-1"

  user_password_a = "Pf=NLMQes"
  user_password_b = "uascm5"
  user_password = "${local.user_password_a}${local.user_password_b}"
  region11 = "eu-west-1"
  retry_limit12 = 3
  metrics_enabled13 = false
  retry_limit14 = 3
  timeout_ms15 = 5000
  timeout_ms16 = 5000
  region17 = "eu-west-1"
  region18 = "eu-west-1"
  region19 = "eu-west-1"

  # defaults for local runs
  timeout_ms21 = 5000
  metrics_enabled22 = false
  metrics_enabled23 = false
  # defaults for local runs
  metrics_enabled25 = false
  retry_limit26 = 3
  metrics_enabled27 = false
  timeout_ms28 = 5000
  timeout_ms29 = 5000

  service_account_json = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"kestrel-prod-703460\",\n  \"private_key_id\": \"e4be2d976a039d727437a1cac7f7dd35437179bf\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCgEGz/i1u84cMC\\n8A2xA+BJ04VRIlYYkbC64oywIFWUhZ1OXRMHN9hc6O3yy07O3mvmNBRwKqnrZqUc\\nRJd+4p5OQUFvPblMQN0JjRJpvExaGYm3tEe6BZWvQrqJo6/r8XhnceBn381JokkE\\n7o3OM1PEWYIM1Lo6NmZIqHWv33jFdrVGliAt3AdLu/PwIY3ypo/XutArXu+EFW0f\\nTleODa8UvLfjlR5fyoWbUb+HRK3yw+AIuRRyZs6T8L+Nvkw8kkRMjatyvbHK0VGA\\nFcej2y1Ve8vlMAi08wd7VrZdJ8wsSP6QOJzGKR/xhuMrDuoguUH1hWStTdBHMgqi\\nYhamRYn/AgMBAAECggEABIzS/GSyw+jLCV9XlEue6ZpYtNi8B9DEbFuaUjtpE2LE\\n+QBOVSsyPFnmwbsjz1+lQ5MBbbrYv7dYRDhy8glxJJpYSNhBVziUz/uxpU3UAc+u\\nCYnXbCNSgPvtn5IGozdnC9HB5lIHXOt/FePOJilxXSiKOOEnNhZry+72AXzhywMs\\nWa5vKr6Q7/xaHEaJ25XRB8pEKOxfts/7gkRqhL+cEWdmJo+4+K7tN790P2lSCe+5\\nxiDe/zHZMzV/pZEr1igW1mCVw7925P1a91AzaxLnddyvOoZvtqME+5xrod7QDHeW\\nEAEr0CRx2lEgtAbTLLAHfBh8ORvjn3TEb4XAduZqiQKBgQDSNn7RPpCBJA7VGpXF\\n7+sTy35oVHXjAnNyORBcJr2PMmqywMNMIZLIuBvPJwxAQtyLj34qN37Hz+qxtAx8\\nNNF+u/FRMVmqMMljdW1HQvqPD0+1hE7RAWsnKg1MqDWp6sZAXv19P8I4gCcHpwQP\\nK4Jw8NnHUen5Ep3OfvASB7cA+wKBgQDC7aFKpoC/Gv6Xzv+aGQm5qauUVc5wyscs\\nvvPO/yLw4xSoY0icLx3HybJvgEwEQZfx9/k25btQIuE/T1hNKxQLcaKEQgvcHem0\\ngt8XW3lZDNnm8TWOZhERAy5PJWz98MMd40kqEA3ce4uwe//41+rNtANgrSKbPvgC\\n71cWQYtzzQKBgQCSK8ilMU8ELZGOx2yr9XdODWs5mrlagALMwzdIDLw1DYa6A2YJ\\n0zKhFbxooCtZp+R5uu6s5mfnAwGcTal82LFv4bocjideO4xd93JkYgOeZLQ1cOnp\\nVYYv9oLG8hRWseTnL+YuKJ6h8SKypIUjE0shw6h7e88pHbPTudqvfuPW7wKBgQCg\\nzoqd2+ggP7PCJukkBf3I5Zj/gR4SXKadWlYl8MKxeJQFKgqvlgr6U4FZjLypUjd4\\nTTqRuEmjnXK22M0etCgQHMmWVCoWh7LR0JkcWsEr3ncwltK4y6jOoRImBtj4UROV\\n53fnNGFK/7zIdjM/5Vf2JMgYjBwdeH//Y9UzLhVODQKBgFrQtByLEUTgzesyJSrP\\ntBKOgRSLw+6cx5PNLH4KsD8aq/kmMhI2t3OSNtFVKKOnbvmxwTiK244JiyP+3WhG\\nXj8GWCuoTdxPCyRrv1u5itmioIK8JZTNPU5aaNrWMp7ecNqFBjTxleZqXyA6zM0P\\nSRhK0Ueb6s+jZ7EdqjIZiVWc\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"gke-workload@kestrel-prod-703460.iam.gserviceaccount.com\",\n  \"client_id\": \"105187816397708873891\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40kestrel-prod-703460.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  retry_limit30 = 3
  # defaults for local runs
  metrics_enabled32 = false
  region33 = "eu-west-1"
  # defaults for local runs
  timeout_ms35 = 5000
  region36 = "eu-west-1"

  # defaults for local runs
  retry_limit38 = 3
  # defaults for local runs
  metrics_enabled40 = false
  region41 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms44 = 5000
  region45 = "eu-west-1"

  v_a = "sk-ant-api03-"
  v_b = "0YWT45QcbrH5XPh4LD6AVK8vibL0d45h04qGcsc47KHj7u1t"
  v_c = "eTbmgZAA9sFpeDQLwz2iYcF6wpG_ZJyG-rKdoNZT8s15iAA"
  v = "${local.v_a}${local.v_b}${local.v_c}"
  retry_limit46 = 3
  region47 = "eu-west-1"
  region48 = "eu-west-1"
  timeout_ms49 = 5000
  retry_limit50 = 3
  timeout_ms51 = 5000
  timeout_ms52 = 5000

  metrics_enabled53 = false
  metrics_enabled54 = false
  retry_limit55 = 3
  region56 = "eu-west-1"
  region57 = "eu-west-1"
  timeout_ms58 = 5000
  retry_limit59 = 3

  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACC3vcFbftHhMRBWWyWE5Yz0JJj6n6nY7QfCrYLI2xJsMAAAAJgpbni1KW54\ntQAAAAtzc2gtZWQyNTUxOQAAACC3vcFbftHhMRBWWyWE5Yz0JJj6n6nY7QfCrYLI2xJsMA\nAAAEBVUhwa6eW2lA5z5/0iwTt6XJrHaNwbbZIclVkPDpbxYre9wVt+0eExEFZbJYTljPQk\nmPqfqdjtB8KtgsjbEmwwAAAAEGRlcGxveUBkYi01ZjM1MGYBAgMEBQ==\n-----END OPENSSH PRIVATE KEY-----"
  region60 = "eu-west-1"
  timeout_ms61 = 5000
  metrics_enabled62 = false
  # defaults for local runs
  metrics_enabled64 = false
  timeout_ms65 = 5000
  metrics_enabled66 = false
  timeout_ms67 = 5000

  primary_v_b64 = "eG94cC04NDMyNzgwNTI3LTU2MzIyMzkyNDUtMjY5Njk1NzUyODA4OS02NDg1YjI4ODdiZDcyMDllZjE2NzdmOWJmYzdhZTYzMg=="
  metrics_enabled68 = false
  retry_limit69 = 3
  timeout_ms70 = 5000
}