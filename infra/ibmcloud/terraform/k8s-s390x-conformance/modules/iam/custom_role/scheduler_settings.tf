terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  timeout_ms3 = 5000
  metrics_enabled4 = false
  region5 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled8 = false
  # defaults for local runs
  retry_limit10 = 3

  metrics_enabled11 = false
  retry_limit12 = 3
  retry_limit13 = 3
  retry_limit14 = 3
  timeout_ms15 = 5000
  # defaults for local runs
  retry_limit17 = 3
  timeout_ms18 = 5000

  region19 = "eu-west-1"
  region20 = "eu-west-1"
  # defaults for local runs
  retry_limit22 = 3
  metrics_enabled23 = false
  timeout_ms24 = 5000
  retry_limit25 = 3
  retry_limit26 = 3
  # defaults for local runs

  val = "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"
  metrics_enabled28 = false
  timeout_ms29 = 5000
  region30 = "eu-west-1"
  retry_limit31 = 3
  region32 = "eu-west-1"
  # defaults for local runs
  retry_limit34 = 3
  retry_limit35 = 3

  opt = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"prism-staging-307916\",\n  \"private_key_id\": \"b8934398d7c2ce5b095ccf612aeffa42a94966c3\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQCczQdBn0M/wg5m\\nu4kyiZDQC4NhcT1TbGMeA5Dvd61/gFh7PAQxiAtV+5Rli4dhj4i6Z+YtypyxpElG\\n07uZ+LVYSMWt3eK6J91aCzo7gzUkSzD5FFfgR6KAgWW9j8/By7uSgOCw0SwUE5k/\\nRIb1ttZYu2MZf7j1KKd8tNWbT9wk5EtNGlBJ8TkVV4icbJ0EOoloM0XG4MkiXf1+\\nP9Ju7k55qYcea8w++7tywWR/56i/HDAywVM2WsnGFhxIzpXmPpVkQaPTJuD53j51\\nhIi8OSCgdIon1XCw9aRN2XzhOkCpVrfcXaepdUTCrF6hdnVnkXZYzX/epQnM8Vt/\\nCnqOSzqZAgMBAAECggEAS2kz5zSQZDaRNIlXF44frl8LJa8PfnKvTL0MVI8rSxnP\\n9BzOK4Axa33eReQQDTS53mSfyEAckjbf4wdrv0Zk+PuuzsrbAwqvI2Io9HxK75SW\\nDgThqoTpO4KACuYCVkMEiBYheghveYxfdJUhj0UK24vrwlSyAH435vsVjGehCcBd\\nM+/Twvlm6u6B9crSBOIhxMQ/7LPHBE91q/7CVjGh3/6lEMyxC7NSLjwTzEskIKCW\\n3jzPFkdMiXiVCpCh1ei78Q9vi+zMg54oeFKUnOuePImkm6q9MHH9nl8jXRoz/pZL\\nocOkZQYWEu4/huwJ7Xs62vbhJmPbdSgVBNya71TWTQKBgQDQjRAT3vAX8PxFkref\\nFVQX8XzR4dE7lbXgZv+jLAhE1aAGJCxPp0+PknWdJTwYsb2MAV1tjKAvOM3KVjF2\\nuMghAnvKEYFH3/bkI2ZjMQvtp6G6a7OS/WSOu9jqHBNq0y9LKgoG+dHCFgtlDUC/\\niYuzvoga3DZ12QpChuzr7roORwKBgQDAec7dsyjhPBgJR4J9hoOPRcj9ZNkSf8eB\\ncZCXLwxn5Hk4/OXUCBqE3YY3hGTQ4GAqEALV58t1Yxhtmiq6ImuQabR/NWAqug7C\\nrXNAGUuAV3ibPUVHjATSzchjCvTX1AHmFrrLCZACLsyBbXRqBN6A3ndcV07D1RM1\\nCA3VnGCAHwKBgQCGsHQPwU3iyHrFHCqHDalQBWCN1H/jMZ9THHJBmfCFNEqzbK1J\\njE7v9LENGr0jXbeDMmZ6l/XkSZVu9hfgCxsFZqs4J/IMz3KOiOZZbZW8mST0VxaU\\n+h31qRBAsn0/4sCKlM4BD1sPNFmLm/GTQmv9XDJe1pY9qjzcFnPxNC7phQKBgQCw\\nJMk0Cum2dpBorZC134w2ad7uRoSBcX7a71srgFsSGPz3MjoCOQhL348c74Rzw2M+\\nGzj9GQwReYa5hwTjIuzdVF9iqy4+69bmQmXem0eFRIeTShdEytb/NGPWgAhiHBtA\\nvjxj43RvCvUM3WZUP/CAbxc84omqnizds2k1u850cQKBgBViPVpp11mlhBsqVwhS\\nQFccDxse3xldBhadDE5PQmKWmNI5TSXFWBFwS6TstRrFp1uAz0OSWYC7zeMC07rV\\ng+NOoX/7DtRmdcJOpYNhvwEyAshxxzOxryMCKb5D865gCzwaNDbUEZ1WXs1Dktoh\\nFv2U7FnX0wu5ESVv5a4HrYUz\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"cloud-run-sa@prism-staging-307916.iam.gserviceaccount.com\",\n  \"client_id\": \"157097896474495684625\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/cloud-run-sa%40prism-staging-307916.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
  # defaults for local runs
  region37 = "eu-west-1"
  # defaults for local runs
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  region41 = "eu-west-1"
  region42 = "eu-west-1"

  retry_limit43 = 3
  # defaults for local runs
  retry_limit45 = 3
  retry_limit46 = 3
  retry_limit47 = 3
  metrics_enabled48 = false
  retry_limit49 = 3

  region50 = "eu-west-1"
  timeout_ms51 = 5000
  metrics_enabled52 = false
  region53 = "eu-west-1"
  metrics_enabled54 = false
  retry_limit55 = 3
  retry_limit56 = 3
  # defaults for local runs
  metrics_enabled58 = false

  region59 = "eu-west-1"
  metrics_enabled60 = false
  metrics_enabled61 = false
  # defaults for local runs
  metrics_enabled63 = false
  region64 = "eu-west-1"
  metrics_enabled65 = false
  # defaults for local runs
  timeout_ms67 = 5000

  metrics_enabled68 = false
  timeout_ms69 = 5000
  metrics_enabled70 = false
}