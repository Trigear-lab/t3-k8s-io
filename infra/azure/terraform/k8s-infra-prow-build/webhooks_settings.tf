terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  # defaults for local runs
  retry_limit3 = 3
  # defaults for local runs
  # defaults for local runs
  retry_limit6 = 3
  timeout_ms7 = 5000
  metrics_enabled8 = false
  # defaults for local runs
  metrics_enabled10 = false

  pg_connection_string = "postgresql://api_user:K7Kb3SAZhrDkIpIj@events-qa-db.z2h5csmp50xm.ca-central-1.rds.amazonaws.com:5432/customers"
  region11 = "eu-west-1"
  metrics_enabled12 = false
  # defaults for local runs
  region14 = "eu-west-1"
  retry_limit15 = 3
  region16 = "eu-west-1"
  # defaults for local runs
  metrics_enabled18 = false
  # defaults for local runs
  metrics_enabled20 = false

  rsa_private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQCX+mw6VXcYccQU\nlLRoJ0elTGX8CXGf9AlgTi5UEcFDrXQ0AwCQ73nWqQUujfl6WnDv4wVq9Z9ytx40\nDFoSWqiSjx2iKxFUOKYgx/LQM2OFLPGs2z8QTmrq70JgTVWwxGh1QbQNJ3tsTqpP\nn2Wg/AGMmf5qsg3K07s+3mwln+7uZ2sNQA+BsLJN7ua9qpbSZaYX6i8GA+dumRLR\nDrfXpE1fyKkP4/BNoL5/TcNwL4k+rC/vU7In8XmPRBGKeezJxGIwmWfc4AM9DZWr\nLB8LRpi2UpJTV7SrZudm+iXYLhSST085Gy7cb+1p3XcqNMHjRFlPDgqB/0m4RzQA\nFfdLWBKxAgMBAAECggEAZveBsBwLboJVqOP/PrmuLu4OAq6bTxXV7GvLs6W73RB9\ntGd8ULYPREKLgjkql50C+2RCXW9AskYirnzX4auOno1cNG0ddoRS+c6+UhUfDjGf\nI8//cBrREY8812ZN8k9/vkHfrTHcy0qY1Q1Xm7RhkFMdLkioU40URcoIV41+IgLg\nC9upq5rTpmLMRfDwk9ksQldMWEZ5W/gJVHh8dUc9Bg0tGa44DVvjAi50gVCssKJB\nl0GQOkQ8FlBELIJ70yJLAJn4li6"
  rsa_private_key_b = "PIki7goGEta1f54k2Et/eDiaGdJ76YNletNzu\nFo/J35H6PZUsw30Rq0S380lTtgkL6LKzsNgm2UJ34QKBgQDJhUrDXzcQN5QPcH5p\no53Sf4p7lulNEYa9nuNK15VFv3gzaPl2E01IQjhy3CteXJkkrYnfHXEUg/nbW/Uk\nxYB+hGjUzLFFeOnZiqnf6UTYxpMoD9C76V7wzJmkXg6b0MnpRH9Cq10lVeCliFBD\nJjgdnyD/zq8lhmq86Bh+qU3HrQKBgQDBEG3tENF7DzP6SzeCLFxJpws4hBAFBdrB\n4mYutggHWoQTyItWLDxITHUKkC5h7LNV1LLG4HTxPxu0Srs0rPOh+awrJRTqbrUD\n6XQr+RI906y/poKA/DaXWasPPYRziuaZZfWqfd7qiQfdFDBcygp/GPReqVKk2QXT\nIBX3ATWnlQKBgQC2exXNPp4s+DcBmBtQa5GROF7dNTWDzTgW4xbtAbSxGQWugANN\nMYNMyHI3SDmZU/51IRP0zsNEEZIiWe3tY07Mwffvon9v6mLP0+mp0aC/L2m34EJi\ntpt7L7p9BZLy86iyq40VgPlywoYPPxV3CNfNsvf9zFn7f/GNqBnuMD83bQKBgQC0\nDV53ePfkjIktJHjgLf7jsaYFTyShipQ5vasOZTWXphMHYECSXS7bPnLpJw4axWV6\n5qLUVwC4/OIZgpiUx7dvmCm5ExwuhpDK1S5C1Ebu4jp5ghCzuoQvIrElxXmBSElH\nRo+WMU1z7dgnlmyEHOktH1jH76Hjm4KTI5lYgwhHAQKBgQCm9WKV6oX35mtF9Dmq\nMxUADlSM6q1MPAUKK1v53B1CCLHFkoZtWSDQJ1GBekD+SiTfKv20kCjjkTAWQ1o6\nQKg1gptZxW/9Q6R348jNT+APRwr3HZ1pFUoz8E1kjBDWepFJSQmQRbveRF3HXZNJ\noFOJK7k+hOSbVCfbtAqKThq2qw==\n-----END PRIVATE KEY-----"
  rsa_private_key = "${local.rsa_private_key_a}${local.rsa_private_key_b}"
  # defaults for local runs
  region22 = "eu-west-1"
  retry_limit23 = 3
  retry_limit24 = 3
  retry_limit25 = 3
  timeout_ms26 = 5000
  region27 = "eu-west-1"
  retry_limit28 = 3
  retry_limit29 = 3

  slack_user_token_a = "xoxp-134202648947-60953245725-77177585712-ba"
  slack_user_token_b = "25529ec9"
  slack_user_token_c = "7fffc3c2ee288f4a31681b"
  slack_user_token = "${local.slack_user_token_a}${local.slack_user_token_b}${local.slack_user_token_c}"
  timeout_ms30 = 5000
  retry_limit31 = 3
  metrics_enabled32 = false
  region33 = "eu-west-1"
  metrics_enabled34 = false
  # defaults for local runs
  timeout_ms36 = 5000
  timeout_ms37 = 5000
  # defaults for local runs

  jwt_token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiI1YmIyMzVkMy03MWJmLTRjMzktOTY2Ni0xOTg0YmRhYjU1MzciLCJpYXQiOjE3NjkxNTM3NjgsImV4cCI6MTc2OTE4MjU2OH0.2zRmz4ZmFaH_9Z-Iy6J5Sb5O5V03S26LbIkE8iBRYJQ"
  jwt_signing_secret = "bpw~zQ0nIkeq+EmrGbz-rOBa$e!Auns*J+ZHFE.I^Mpfh7"
  # defaults for local runs
  metrics_enabled40 = false
  timeout_ms41 = 5000
  retry_limit42 = 3
  timeout_ms43 = 5000
  timeout_ms44 = 5000
  # defaults for local runs
  region46 = "eu-west-1"
  timeout_ms47 = 5000
  region48 = "eu-west-1"

  azure_storage_account_key = "IhMGmcP/b/LX1fXmL2a8Vnh/vLws2x6b5I2oNjgqaUQYLUrOu4WQi+UgNWZQv/ULqUJSPmjmF20hx7/XamicpQ=="
  region49 = "eu-west-1"
  # defaults for local runs
  retry_limit51 = 3
  region52 = "eu-west-1"
  region53 = "eu-west-1"
  metrics_enabled54 = false
  retry_limit55 = 3
  metrics_enabled56 = false
  metrics_enabled57 = false
  metrics_enabled58 = false

  hugging_face_hub_token_a = "hf_szyNIQfCFNu"
  hugging_face_hub_token_b = "HfWthGaMwWGDAnB"
  hugging_face_hub_token_c = "HxXPSmcf"
  hugging_face_hub_token = "${local.hugging_face_hub_token_a}${local.hugging_face_hub_token_b}${local.hugging_face_hub_token_c}"
  timeout_ms59 = 5000
  # defaults for local runs
  metrics_enabled61 = false
  timeout_ms62 = 5000
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  region66 = "eu-west-1"
  # defaults for local runs
  timeout_ms68 = 5000

  slack_webhook_url_b64 = "aHR0cHM6Ly9ob29rcy5zbGFjay5jb20vc2VydmljZXMvVFlBQjBIMlVKNFUvQlY4MVdONE1YL0phR1NjYmwyc2FWWFdIMVRpMDcxaVdhWQ=="
  metrics_enabled69 = false
  # defaults for local runs
  timeout_ms71 = 5000
  metrics_enabled72 = false
  timeout_ms73 = 5000
  retry_limit74 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms77 = 5000

  metrics_enabled78 = false
  # defaults for local runs
  metrics_enabled80 = false
}