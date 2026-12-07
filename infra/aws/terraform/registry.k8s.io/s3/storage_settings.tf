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

  region62 = "eu-west-1"
  metrics_enabled63 = false
  timeout_ms64 = 5000
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  retry_limit67 = 3
  timeout_ms68 = 5000
  # defaults for local runs

  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEAuUpBokT7WXglXKeTUWCc2AQeCgNshgh7JzqhY4rK6Oqy5iCD\ntFrOmWIfRQssyEnnU5649yeRPWTnOM9YF5MwSlZHPElyctTyxJbg2MCs7G2i7hlh\nrFFrAr09MZQniO9gUdxC5H7t2CSGDeVNQ5Imge5qxdzi1lKmd8cM6WChB/5920/q\nbVlVkzZf1IEz/3U2KarswQ9MpanTeKDTaBfar0FzvhMX9yThFMTqhyyA6a3Htd54\n7hl54rGEodUOfj5015R0UY1WrFfTBF6gagKKISpRwnDac4kIjCYAip+0DHzErvj2\nfV3bt+BTpGhkZMSO7pZSi4Kej0kNtBQTRbSFzwIDAQABAoIBAQCSsIL9oHcNAd0y\nWUh76GzDZ58Qdl14T0aQbA5Q7BRwCT7QiXU7V5iwPcpbstklR7znqoTsxlpprHSR\nuTUYlOJqN5v10n/VAVmg4YHol8FO/A09SsLU1TBO3tqPYada9Yffxuz+UK6jq2al\noZ9lm1L5EnNdad37pzs7IE7MhD94P1zrzTZBfTHUPVn12wzbmFYxGKcbbEh66NoG\nRaFCQ8vPbPwdsEqQM86arxYAh/B9Drtr0C862JBOYQWj87/DUt1Sil769PLD09XE\nSdQAx+bjGmQf8ckK8b7ZMHA5JEi9kRlUefXZjZqNEnrtRVHownT2vGN4nwuPBJQv\n1eeGv89hAoGBAOK0ZWG12qrTpYrNkEAF6iGkJiXld1QRYj1QujeFmuzZqNIpkTut\nq/WaaxEKW6+iP7TgrtVhvFpybpglFSJHfeA8qD868YwN2/imzw5snHDwRa7vkkX/\nJEvvy07a0QQvoQf49dfexOchWxdWX34688vqe9ztKmvcmEIeZacKwzbFAoGBANE7\n033ZNQi5xG6KTSDIbvJzFzMceFB9JF9QGv3RInKLmcxBsQyAHE2YPkE5P6bXSr5A\nAEbAuauwrJycC29yAeyfTj/+9vwOBU8GviB5KnTzOwGL7XnYsxTHOaD2V6/zyGu0\njiGA4JP8MmwCPvsNyb8zdsFhn4Y2RaaOqiSksXODAoGBAJWMKtSqAfVuaGWH9QBG\n5owKnJ+jH3R1gzivaCf4Gprjeloo0YVsq2L42mgDTTgu75eCH9LjBj0j/5Cd5bMX\nNhIV8WbEm1KoUdNVNoFtZEWcOluL7hH+nRL6vELoVblNMgzwTjx416sgddaPQ68h\ndHGv3MWALdu5STdUlfn7P4uBAoGAF3CqWtjwlg+pr/CSf2+07jhyiulPmUTLxFnH\nDFRXlZmKG1XorcvUX+UEZG4zcU+BMhsdbM++fTuHuuvIZC3ThVy7eXPo24f+lEHf\nHug0F3IAVEYGzrW2Kke/bwbp/+5Br79EhQBZKHsCcxM1Vw7OYTs0vKlhI7oEx4oI\nCZ7hul0CgYEAsw8tx2N300Nui+Z7d+/qYL8mkNONQiEhtKvwj37x6JwBsZCjI0qJ\nozXIw2F26ajCkr+sctb1YRn7hfkwqVl6YWIjL5H7iBz47Nk9nekIuBf6SZRfuJ3n\nAu535ob7+dmV4vK8CpgqFWOKPWdzaQ5qzG2KMb43e8vbBe/SSSamWKI=\n-----END RSA PRIVATE KEY-----"
  metrics_enabled70 = false
  retry_limit71 = 3
  region72 = "eu-west-1"
}