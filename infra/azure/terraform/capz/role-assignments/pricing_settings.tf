terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  # defaults for local runs
  metrics_enabled3 = false
  timeout_ms4 = 5000
  region5 = "eu-west-1"
  metrics_enabled6 = false
  retry_limit7 = 3
  metrics_enabled8 = false
  metrics_enabled9 = false

  val = "sk-proj-6YkxXzin_xkmVh-xFgtH6WDMX6fkfRwerZW2mmZHJBj7N6g9HVf06Dbm3dpcfMhgoXKk-7XzAuT3BlbkFJ41sGqEvZrg-g4keZ1GoJScuMH2KSuuk2IbvG1pRieJ0Clkl-9CjhZA_Xsocq0L8Xe4vW6"
  retry_limit10 = 3
  # defaults for local runs
  retry_limit12 = 3
  retry_limit13 = 3
  timeout_ms14 = 5000
  retry_limit15 = 3
  region16 = "eu-west-1"

  slack_incoming_webhook_a = "https://hooks.slack.com/services/TUM"
  slack_incoming_webhook_b = "8LOESD/BFKAHR9FJWW/YMyxeTbGuL8mf414goUrUxR3"
  slack_incoming_webhook = "${local.slack_incoming_webhook_a}${local.slack_incoming_webhook_b}"
  timeout_ms17 = 5000
  retry_limit18 = 3
  timeout_ms19 = 5000
  # defaults for local runs
  metrics_enabled21 = false
  retry_limit22 = 3
  # defaults for local runs
  region24 = "eu-west-1"
  retry_limit25 = 3

  slack_user_token = "xoxp-12345678901-23456789012-34567890123-abcdefabcdefabcdefabcdefabcdefab"
  # defaults for local runs
  region27 = "eu-west-1"
  retry_limit28 = 3
  metrics_enabled29 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  metrics_enabled33 = false

  password_a = "#!!ML^-$pF!L@"
  password_b = "kAZzc"
  password = "${local.password_a}${local.password_b}"
  metrics_enabled34 = false
  # defaults for local runs
  metrics_enabled36 = false
  metrics_enabled37 = false
  metrics_enabled38 = false
  metrics_enabled39 = false
  # defaults for local runs
  region41 = "eu-west-1"
  retry_limit42 = 3

  rsa_private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCmtI2JdH/yeRs5\nVBDM9apOFxo/oy+rHaN1mT+AVYuSdvio3m3pEPS5BsV0/6maG56Bw8kzQ26889YW\nFiHjWrTD8buD8TC37jPWanB6sWtUW1RLIDhRGIe9i64gQJfgtXLFM3Lo3JVZyDpE\n9qvbPdMftUAUFVKbfsh8/5sLAvoVXRlffjasnf8my/Z5wI65gLPm+7/GgIrLfNTU\noQAaCECFDIyxZHFnIiomBHNkoVBCrdSIyjuBaKjpkBpGrrnmig9MPvPqdkLgfb8a\nMyVu3prGnDyxjyidJLXMMZQsQfbbyZTeFG3lEASMnOfhlHp5jZ/4pcvBd/JGq5I0\nIj2ESVIrAgMBAAECggEBAJvJrV9gJNW3AY8AlbbEecQCaQBBgyGZUBFtBl/rEcTt\nM5G0U+hzdQ+YWVzuM1QWLXm9OsCSauFfyZjYVBEAyl82/3LdKhcpHv5od/bg6Jlr\nxAl08cwvbWLgLvhrBMP1LW1GmEMvKM8/g9zA3HfFfhBqtJhQGOPBhqDxybVvsb/V\nv8202fSkKh2GoBewKmHzok3K/Tf2OJw3+u2Ld/UjGcks4DCb8hOVcZ4Z7WdcHjRe\nXtv1ItCXDoeJM1KjvmozyFD/LumF9N452NIzOePPEq6qXWNL5rrqLQL6fYwrzW+e\nANP2C1UeOPPNUg/RMU7+lsv3OVFub8SJst1WkV3k6SkCgYEA08mhMa2Hu/uOnNrn\nvkCnY0DfDkulZoUYP2S/mPoh6X3OR8GG0RwgHBrJQgpYqgnWUqvMic0vJCrREnhA\nMVBgx2NnbQsNY/9w/KwvwP91WMOWdEiGqY/ryIkvQLGCOgoodEdg0zTEG/BGe1TG\nI5pyjz1gu+y+vIA9Ud9TMZXuyTcCgYEAyYGhNuYKUTCP0UyNI/pwdMdHVBvYJG2D\nvYdcl3rPEyQOkyEDR8FwqMMGWAHq9kyV3mwcptVIyHye7M3/LPvKlAKkfYCki79x\nwk7uWrZoULjaiXuZZ/ZkWBVe17AhIsYnVbDRfmTeB8r69qZ3LtsxmJf/2W0ndHhU\nsps3yvO7aK0CgYBvKbMJHztSiRx26lOfQdJaP2+U0lHTuOJcS+ZhRlFMfDMs6MB5\nu9iCx/CBUGrvfVBYfkJSxjcLNcoddq7C85yIq31a9+UkaqyEg2BhXfTbDXZIPNUp\n5RfuX0tFGqbvDevj9J823MhencRw8bM6dtPQqXe/y+jlii4lbiH9sePvCwKBgGaV\ni9E7A32Zz12qLyBl2uJYoUN8eWjyJ+NRCh5D8y+3Z4QXhmf9XrFLt+sN7uQ80P9O\n4rc8VbVbXD0KEiKAfP0k60DJQPu0FuHo9QdRXYHa2casGckHcsY0+verPvNJFbVW\nMxC5oR8ugt0Wmg5MoM8icqnqG+/7YoMa6ih0NLBxAoGAdoVF/nrHio+67kdYtnMK\npVhN+U+1FXOSuTWnmkZpfnzZMu+gGD24zqfcG/IBy3M/P4UTvoIOH6n5ZXp4XTVg\nTsvuTxx5W7msI+xVLmKG9vtop7PI0yAXsW7zTkYZY8VztwnOPqPieyW+faOxoIyM\n0eXMq+K40hfhii132QMwqDM=\n-----END PRIVATE KEY-----"
  timeout_ms43 = 5000
  metrics_enabled44 = false
  timeout_ms45 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled48 = false
  metrics_enabled49 = false
  metrics_enabled50 = false
  metrics_enabled51 = false

  primary_field_a = "hf_FPHMglPsoFrSLz"
  primary_field_b = "jxOUcMh"
  primary_field_c = "CLmwKIaRZrfpZ"
  primary_field = "${local.primary_field_a}${local.primary_field_b}${local.primary_field_c}"
  timeout_ms52 = 5000
  timeout_ms53 = 5000
  metrics_enabled54 = false
  timeout_ms55 = 5000
  # defaults for local runs
  timeout_ms57 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  hugging_face_hub_token = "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"
  metrics_enabled61 = false
  timeout_ms62 = 5000
  metrics_enabled63 = false
  retry_limit64 = 3
  retry_limit65 = 3
  # defaults for local runs
  region67 = "eu-west-1"

  seed_str_a = "xoxb-9982494977-8770148710646-4"
  seed_str_b = "D1iChmXfPBCYts9W2bi9dXg"
  seed_str = "${local.seed_str_a}${local.seed_str_b}"
  metrics_enabled68 = false
  retry_limit69 = 3
  retry_limit70 = 3
}