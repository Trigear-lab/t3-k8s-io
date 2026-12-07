terraform {
  required_version = ">= 1.5"
}

locals {
  # defaults for local runs
  timeout_ms2 = 5000
  region3 = "eu-west-1"
  metrics_enabled4 = false
  timeout_ms5 = 5000
  timeout_ms6 = 5000
  metrics_enabled7 = false
  retry_limit8 = 3

  metrics_enabled9 = false
  # defaults for local runs
  metrics_enabled11 = false
  timeout_ms12 = 5000
  # defaults for local runs
  retry_limit14 = 3
  retry_limit15 = 3

  id_ed25519 = "-----BEGIN%20OPENSSH%20PRIVATE%20KEY-----%0Ab3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW%0AQyNTUxOQAAACBzxrCgVKoeFUyz%2BWqL5e8nR9593hDinjHmxv8YT1MGxwAAAJAUsiBNFLIg%0ATQAAAAtzc2gtZWQyNTUxOQAAACBzxrCgVKoeFUyz%2BWqL5e8nR9593hDinjHmxv8YT1MGxw%0AAAAEC7n3s%2BXtWvp6gv6f4rGm5waz6QEik7C5RSVIlZB%2BeBznPGsKBUqh4VTLP5aovl7ydH%0A3n3eEOKeMebG%2FxhPUwbHAAAADG1hcmlhQGFwaS0yNwE%3D%0A-----END%20OPENSSH%20PRIVATE%20KEY-----"
  retry_limit16 = 3
  metrics_enabled17 = false
  region18 = "eu-west-1"
  retry_limit19 = 3
  metrics_enabled20 = false
  # defaults for local runs
  metrics_enabled22 = false
  region23 = "eu-west-1"

  buf_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiJmZmZhYjAxZi0zOGYxLTQzODktYTNkNS1mNjg0MzQyMzdiMWMiLCJpYXQiOjE2NzI5NDc1OTMsImV4cCI6MTY3Mjk1MTE5Mywic2NvcGUiOiJyZWFkIHdyaXRlIHByb2ZpbGUifQ.chVeGZ4xSWvsJL0iWlCT6MUoTUBYoHntybMG0NVHu4Y"
  buf_2 = "fWICNX6~VXHIrPe*Hobo$cj_zCMLAs5jGdNfKu$r6O*HIeoSn-"
  retry_limit24 = 3
  metrics_enabled25 = false
  retry_limit26 = 3
  # defaults for local runs
  region28 = "eu-west-1"
  retry_limit29 = 3
  metrics_enabled30 = false

  rsa_private_key_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFcFFJQkFBS0NBUUVBMDU2Y2cvQ1Jmd21Iczg1RENmc1k2NkRwaHlzTGQ2N3E2eXpnSVl2bzBCUG9zWlZ6Ck5vNmZXb3Q4aVdPRy9FL1lkaGlmWTFEdEljOGZPWVJFQzRCakxLWjFzTGR3d1JiU2JSdEptQllhWkNkY0l5UTIKMWVPNWMra0xWYlRVdjlvLzVlYlVWb3BOQUpCU2pQalNyc3hZay9LTGFXM3V0dlh5Q1Y4M3lWbE4vQW51ZzJydgorQzlOZlIyYkNPZkF3b0tWMGJkSFJZeS83Ny9TWWgxZ0gybFJ6WjQ0SVRtOHU4dThPSnk2WlJNYjZUN0VpTzE5ClJvWW4wb1o5Um9tN2RhZ0RJR0dCRkJnTkxkdnU2MXR3RHl6NTRTN0pmZFNCMzYxTGVLMzcvTyt3dTB4ZzRIUG8KQmxwZUMxcWVvSDI0WkdFQVFLOU1nV0hhamtXQ3NyV0h2YzIzbFFJREFRQUJBb0lCQVFDd1RjeUgvN3kzNGZDMAoxSHIxcmNTdFNucEVxby83UGpkcGh4R1Q0VVF0VnVqZVNteWFYMmhUdnpJYUpGa3BqRHdDNTdDaXhhRktNWTBLCkZpKzZoVlFhdHZRR0xrNDZFQkZ2NVBRRFNTYmptZ2NoSCtLdmYvSFpwNlpSMlQ0R09JWlR1MlBjVll5aGs1dXkKNXZwZnRzOTFNdlVDK1J1UVFvZExWNURhcHhSWmpVZ05LcjN0V0NtUE9wTW01bGl1UFMxRlpQRmdVUVhuMDFOUwozblNsZmx5dnVZM1d3K2VIMlhqMGJUdjU5TEpqc1dBQ1liUHREaDlNVmlxQnhOZ2NEdWJQb1J3SE1BQXlEaE5TCkNBblltcG5EWUp0OEpBVWRFeTNwdWFDWGxqWGhLZTM1dXRMNlFJN3BFSzZ4NXF3a3NoTnJrb1JMVUE1aXlnT1EKQnZFaHh3VmhBb0dCQVBoTnZmSnhpRW1VNnhKdTdnUUF6aDE0VkFwOWtzZFlGYXFPNUFiV2RaQXNydXpJRmtyNgpadTNwbmNKZStWWk8rc1grNmRhUDU2aUxDUjNHNU5KdEp5Qi8zMmk0dTJTT0ZEWjh3WkQ4WGxSbEZlckJpYW9wCmpXdEhQa09Ic0tzQWwwK1Qza3dWRW82ZkU5dFNkWXJMb2dyaCtzWVpWd1Q2aWhkSGw0T01BNHVUQW9HQkFOb3QKeVNVc09nNXBsYWk5YWlkOGVSMDZOUWdyTFVxN3g3eExlRlF6NVRybm5Ea1VhZHRtc1NJZEo2QjdNM3VZWDF2TwppUlJJanNLcjgzNnJSVGN5dExXZmRWTXJlenRHZXAwcGtZYXk2YmVKUUhLVENOdXVxS2hiUXVMZ0NsVjZDdHJrCnl2WnRwUENtQVVKeTROY1Zzb0ZBcTRZQkJaTTF4UkV6QjRGbGpUazNBb0dBQ29aeEdNZkxPU05BMjZVc0hhdFQKRVZpNlp6OXZhMWZHZzFaUFFDTHpGTXR3RnNWY2ZJMGtzODBGVE9udHM4VGhTR2RIempxSFhWT1hiVld5K1dCNwpHaHVSZ3NUaDNKOVJLQVlkeG1HTU5oT2EzRHFiOVVTUnBBeC9EU25CU1Y1YkM1cCsvOGFjNU1MRmVyU0NHd0lLCnVsOWQyK3ZURG5qNFJZaFpXZEFqamxVQ2dZRUFwa2M4eEVyWG1FSlozL2N6M3hJYlQrNGJtclVsV0k2U1krdjAKc2QrM05WUnRHSWQ1UWRBYThZL2NzbzhTcG9Cek5Jbk1xUnUvU1pnNUEvSE4xNHFhZE0wcFlwQ0I0NlFNTUprTQpvdWJaL3Bubzl5a2VHQ2Nkdk9tSXFWWHNLa2JQM1JGL3FaM1lsZHMrbklEbTRLVlZuUEpIaHVKaWVGWURjZDg5Ck9oM0dLck1DZ1lFQXRtdXRwZ1FTK1VDMHBiYXUvQURra1NQTWF1MUFQQW5vS2FlU2hmRHNEV3JoQ0hQMDhTZnMKblR4ZEh4WHRBbFhXeEZET3VYUjlKVXlHa3ZOQjBRdnAyY3ZMSysxcnFMc1F5K0ZLRFNnNmR1c1c3NzRMM0FEdgpPQVkrRzJSSGtmY21ud2JCQjFzZm1PaTViMkNndGlTYUFiLzUyYjFqUXBtT3NkcTVWcmN1UytjPQotLS0tLUVORCBSU0EgUFJJVkFURSBLRVktLS0tLQ=="
  # defaults for local runs
  region32 = "eu-west-1"
  retry_limit33 = 3
  region34 = "eu-west-1"
  timeout_ms35 = 5000
  metrics_enabled36 = false
  retry_limit37 = 3

  client_secret_a = "Qzt5Q~voEabNSc1RqMSC3Avr"
  client_secret_b = "Hcr4_bxUFeKSs0dc"
  client_secret = "${local.client_secret_a}${local.client_secret_b}"
  metrics_enabled38 = false
  # defaults for local runs
  region40 = "eu-west-1"
  metrics_enabled41 = false
  retry_limit42 = 3
  timeout_ms43 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit47 = 3

  ssh_private_key = "-----BEGIN OPENSSH PRIVATE KEY-----\nb3BlbnNzaC1rZXktdjEAAAAABG5vbmUAAAAEbm9uZQAAAAAAAAABAAAAMwAAAAtzc2gtZW\nQyNTUxOQAAACDfwmPvGmNtlXNgbE3BMICLDKG+vq8oMPVqtNhnTmancgAAAJC5piSVuaYk\nlQAAAAtzc2gtZWQyNTUxOQAAACDfwmPvGmNtlXNgbE3BMICLDKG+vq8oMPVqtNhnTmancg\nAAAEBjTEZnINOUZY8lizIZvUUeCN25+6c/CHpuJ8u6Aykrpd/CY+8aY22Vc2BsTcEwgIsM\nob6+rygw9Wq02GdOZqdyAAAAC2xlbmFAd2ViLTM1AQI=\n-----END OPENSSH PRIVATE KEY-----"
  # defaults for local runs
  metrics_enabled49 = false
  # defaults for local runs
  retry_limit51 = 3
  # defaults for local runs
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  metrics_enabled55 = false

  retry_limit56 = 3
  retry_limit57 = 3
  metrics_enabled58 = false
  # defaults for local runs
  retry_limit60 = 3
  region61 = "eu-west-1"
  region62 = "eu-west-1"
  region63 = "eu-west-1"
  retry_limit64 = 3
  timeout_ms65 = 5000

  azure_storage_account_key_a = "OlLxBtOsDMGKZoNYlRCsdVMvzC0bT1VD8cSe"
  azure_storage_account_key_b = "HX/K8CNTQNZZWNfA3/FTcGT2gxRfxlQFGdT0xooGRnP8bn0yHg=="
  azure_storage_account_key = "${local.azure_storage_account_key_a}${local.azure_storage_account_key_b}"
  # defaults for local runs
  timeout_ms67 = 5000
  metrics_enabled68 = false
}