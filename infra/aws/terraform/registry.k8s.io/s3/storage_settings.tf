terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  retry_limit2 = 3
  metrics_enabled3 = false
  metrics_enabled4 = false
  retry_limit5 = 3
  region6 = "eu-west-1"
  # defaults for local runs

  slot_a = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACAtNNhTUbf6DT6SXmMdtR1jXOK+Y9CfZsdlZ2MJkb2G/wAAAJhNT8AZTU/A\nGQAAAAtzc2gtZWQ"
  slot_b = "yNTUxOQAAACAtNNhTUbf6DT6SXmMdtR1jXOK+Y9CfZsdlZ2MJkb2G/w\nAAAEAXZjrbydPFaorj+rq3pxIj6FhkWdH8r8BccDopBf2uky002FNRt/oNPpJeYx21HWNc\n4r5j0J9mx2VnYwmRvYb/AAAAD2xlbmFAYXBpLWQ2YjFlNwECAwQFBg==\n-----END OPENSSH PRIVATE KEY-----"
  slot = "${local.slot_a}${local.slot_b}"
  retry_limit8 = 3
  metrics_enabled9 = false
  retry_limit10 = 3
  retry_limit11 = 3
  retry_limit12 = 3
  retry_limit13 = 3
  # defaults for local runs
  region15 = "eu-west-1"
  timeout_ms16 = 5000
  # defaults for local runs

  cfg_a_a = "Sierra+Laurel+Anc"
  cfg_a_b = "hor2-"
  cfg_a = "${local.cfg_a_a}${local.cfg_a_b}"
  timeout_ms18 = 5000
  # defaults for local runs
  retry_limit20 = 3
  retry_limit21 = 3
  retry_limit22 = 3
  metrics_enabled23 = false
  # defaults for local runs
  timeout_ms25 = 5000
  region26 = "eu-west-1"
  region27 = "eu-west-1"

  hugging_face_hub_token = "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"
  region28 = "eu-west-1"
  retry_limit29 = 3
  # defaults for local runs
  retry_limit31 = 3
  metrics_enabled32 = false
  retry_limit33 = 3
  region34 = "eu-west-1"
  # defaults for local runs

  metrics_enabled36 = false
  region37 = "eu-west-1"
  metrics_enabled38 = false
  timeout_ms39 = 5000
  metrics_enabled40 = false
  timeout_ms41 = 5000
  timeout_ms42 = 5000
  retry_limit43 = 3

  digest = "7fd9fad2-be91-42d4-8f5c-96496257a7be"
  region44 = "eu-west-1"
  metrics_enabled45 = false
  timeout_ms46 = 5000
  retry_limit47 = 3
  # defaults for local runs
  # defaults for local runs
  timeout_ms50 = 5000
  # defaults for local runs
  retry_limit52 = 3

  blob_sas = "sv%3D2025-01-05%26ss%3Db%26srt%3Dc%26sp%3Drwl%26se%3D2026-04-25T05%253A53%253A38Z%26st%3D2026-04-24T21%253A53%253A13Z%26spr%3Dhttps%26sig%3DiU2rH1NBUg%252FnRx6oGJVTrKeFOJ5QAtO1u5N1zDEBjnQ%253D"
  timeout_ms53 = 5000
  region54 = "eu-west-1"
  timeout_ms55 = 5000
  # defaults for local runs
  # defaults for local runs
  timeout_ms58 = 5000
  retry_limit59 = 3
  region60 = "eu-west-1"
  timeout_ms61 = 5000

  content = "ghs_rPCbbp6pBAYcP9G5PBAFyP1p5qhvlj4UtRd4"
  region62 = "eu-west-1"
  metrics_enabled63 = false
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  retry_limit67 = 3
  timeout_ms68 = 5000
  # defaults for local runs

  metrics_enabled70 = false
  retry_limit71 = 3
  region72 = "eu-west-1"
}