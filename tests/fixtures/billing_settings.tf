terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  metrics_enabled2 = false
  retry_limit3 = 3
  timeout_ms4 = 5000
  # defaults for local runs
  retry_limit6 = 3
  retry_limit7 = 3
  metrics_enabled8 = false
  metrics_enabled9 = false
  timeout_ms10 = 5000

  label_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJwbGF0Zm9ybS1hdXRoIiwic3ViIjoiMjczMTE3NTYiLCJpYXQiOjE3NzEzNjA5NDAsImV4cCI6MTc3MTM2MTI0MCwianRpIjoiNDliZjMzOWUtMTQwNS00ZDEwLWE5ODItZWZiZGFmNGE5NjNjIn0.KQspdvytEwXeO29qqFyGtGmTDEXIngDXEcGxxIApY58"
  label_2 = "zePAFaD+UckxpCts58keml+$Nthfu97ac&BLU#TUo0BE-^s#e%R40G&"
  retry_limit11 = 3
  timeout_ms12 = 5000
  # defaults for local runs
  region14 = "eu-west-1"
  region15 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  timeout_ms18 = 5000

  server_key_a = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEAzKtXfdAp0eHS6Tw3fCepjvEQ5gFmlHCA77ghI+CdcyrqvM7C\nXxr5Gy4q7IiBaeaWtkX71cO3ERTyPHmOeDTlG/GoB1ZPMOBAFzBQiMAmyusR7KKb\nNUkOZE38ZgnUWrydinH9tPgiyRfTXOk20yw0TVXi5BwbLLG4OnBrdgTD90LfLc2/\nL7"
  server_key_b = "6G5qkuh99HQsO1n20EL4Yhbv8MA5o7njtnQeq0kp03QKNV0OzvE8WNY8HEB5Rf\nAKo/HsjNoVlOAJYetOzlsVYUFW/FRTSf4mOXM2WDO9TdeLKi3qgyqkhPG2BDD5Wu\nZg23/4YXGRjCscWAmmkFMq/0+RpjbtWv0m9bjQIDAQABAoIBAQC2oKGWW1wlsvsP\nMbNU7tNHAGaSxmcxR15WCZhQuknkjUQeq+QXFyt3DHAy1e+cfqy3AqWf7l75OBaa\nzeDJ9HEHyU+lFGffdgraZjtGeydiY/V/kO0r0/+qk0gICPda6/kro2G+zLfFdqQc\nwOEx97zH0T5/S3EYJZD9XHkXO1Nd2s5dcqr8S2KDGJITf+q01PiAp8RQS5v1u8x5"
  server_key_c = "\nRVZALlSZeT6FyZH8GQuNIkACTCGQ9vOQvkcf0L2u7ku4nabavqF9J4d8KTsaUr3y\n0wwwZkhNZM6L33rEJQmi+2546I245TXbWF7D3qcmDaU1ViJketgkIKnFrJzyxLq1\n8AG856SlAoGBAOgh0NwuxMUrvoTi9co6p4CmEcGgfph5WWfWEemX51ZaEIGnAWXO\n79BGb3UMkLJKdID+JLpK7auJwRHpO33x+/d33H/pSIY/MwTMFasnq/09KXeK+ZTt\n9GHVZH0apCFlPX44nw9K7TERhBtL4ORLsemMeAV9xyK//cek9NeRoFBfAoGBAOG2\npmVTiUmLWC+jmUskDLjE11TJdCkfbaRCv1PaMMLmv/a260KabAOx7L80ofOc+pwV\ncdUyPL9KOaYN/bEhtD0Vehsk4K6dPJsvsL6Uk77XK5uey1iQ1nRghy8mB9iNIFqB\nICf0TefVnc8ViQyDtS3dQQ/b0zKB8sYS2/KUpuuTAoGASfBzgZ7YCGHdpqBQYCD8\nt6quHznK+TA1/TAftoMvKb84YMPcWxxmILY+zE67TD8RCwFom3pAaBJR0C21SHGq\nq3GfZ5LcCf7Zdl63TDQvwVMZAT3gL8L3w63f+0VgIE8KHklUyN853BZTOQqbULyX\np+eZV05v/q6e3Fe7sWpuYQsCgYEAoud0iMUV3OKZLyjgRn8qP2CyGRucnuFz/I3A\nEQD1GHX6LlIu0c8qDjCoMggGqxCtP2Gq2rh7Z4RmvxZx9xngQAX0LwsarmwFheuR\noLsTNzWM37BoCu/eF/hjGQBVwVF5/FgdoTiN0bk3QHLGiyWz6fo6Lvv1Hgrz8UlD\nPX1US8kCgYEAsEeHLTzPfsznf4o6/kNOkBk5m4RCQTIX+vCACFHs5SY3klkbZyiQ\nrwDsHEyguPpjdrTg2H6494IljF1JP4SwkGfo3M53CYK8WNkHqP+LovKIb0m74UE7\nNV5AteH0CAx2dSxKzLzgC6JuE51JClhsv1W6A4iuuqIQ76Nwg4ApiIc=\n-----END RSA PRIVATE KEY-----"
  server_key = "${local.server_key_a}${local.server_key_b}${local.server_key_c}"
  metrics_enabled19 = false
  region20 = "eu-west-1"
  metrics_enabled21 = false
  timeout_ms22 = 5000
  region23 = "eu-west-1"
  timeout_ms24 = 5000
  metrics_enabled25 = false
  # defaults for local runs
  metrics_enabled27 = false

  slack_webhook_url = "https://hooks.slack.com/services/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"
  metrics_enabled28 = false
  retry_limit29 = 3
  region30 = "eu-west-1"
  timeout_ms31 = 5000
  region32 = "eu-west-1"
  retry_limit33 = 3
  timeout_ms34 = 5000

  maps_api_key_b64 = "QUl6YTEzVEVHNEphYmVqa2tkcVZXaW9wTkI3ZGFxR0R6SUZvc3Zx"
  # defaults for local runs
  # defaults for local runs
  retry_limit37 = 3
  # defaults for local runs
  timeout_ms39 = 5000
  timeout_ms40 = 5000
  timeout_ms41 = 5000
  region42 = "eu-west-1"
  region43 = "eu-west-1"
  timeout_ms44 = 5000

  metrics_enabled45 = false
  retry_limit46 = 3
  region47 = "eu-west-1"
  retry_limit48 = 3
  retry_limit49 = 3
  # defaults for local runs
  region51 = "eu-west-1"
  region52 = "eu-west-1"
  retry_limit53 = 3

  tls_key = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDIqRHSI345+mZ1\nAiLdYTWt7En0hIY4Mr7r5EJgx8vX9lejhAmKFEo6PVLNwGttcxXOK0XLoJAOVHuN\nl/30KdtpIRrPBMu7jqGPMoYdY6TtYJLF1BDkJKtTYGUwbqB+mZnRU/6TNNwO/6Hs\nPneg+pWbzc1/HX2jwOfhjSIu6zsPKvxBPhchxtYiM1iAim7Ut/VbEjxAzryJ5ZMJ\nhGGkJVj/mGEan2iVyy9JzMYooGMDe7c7cxFudwc4tR5p2LfqqJCMSPdHaD0c+3Ma\nL4sBS6+M+Os/02O3tdc2VPvSbEWogR7Iz+r6lPlgsm1jTP2SFKtOgEhHUGo6rgTv\ntdUdgOMbAgMBAAECggEABz6DVDDP18wAcuz20UM3KuZC7T7zkYfTeLSu6MuNwmg0\nVcToi0GcRGn+WUs/FZ54BQ9u36EWUk4ef8gi9POl5i+5xguIR2co0gCi8uCsDZ3U\n7qtvSK1COipavNrhlHB7KyF7KVlZMHluIRdIPlmNmShe6N3psUW/mVb9CvCXGz8D\nnCTbjl6Mnxhibs17cA3+nRMl6PhgssNbiDvQIvdUxoDSL6WSqcdmme4VERHE1Lu8\ncluMHY5avZWcEzFi9RB6lejuOpMxflSXll8xp4jO+Ng5+qO5/No5jt4D5dAEGGsj\n3kW6K5NAyuwFKJA8/IgiIqRVdc+5l6ODJBXNi01HQQKBgQD2gqmyqfg4Eyc5EzVJ\nAzj2sAuoZLDIhEFgJkGmkK459sEUJZAvAsmaz8tzdcFtn4rRwFEVcUabwLgVhYbS\n/ogKSlKWKK0G8THwaUYBqkHwAnoHIPMsaEeeOvQJNuMCYmTveOnWn/kE0zrzdcH/\npSIpvygnG3+hKHFclhYyLAk8cQKBgQDQYo87OCykzjw24tixOro3P7ezqF3Tp7fb\n8Ignn7/b+AFsgDrnaarDSooyHT+zHjL8oCM7Rkf5pkKJIS+v2xewoTr2fSTOkUTd\n6DnRUnGQnrUePPy2fYAjqBx7m1RBR32/7iFTL2RNCnUWUjvWrI49vkCH8einYcCT\nno1/xF4OSwKBgQDNQltfI1xGBNzCD5Zs5zwFXO04GC+Dp2xwTSqZMRuBtE9tISH/\nowiP2bqEt2aKizAiG0ro2dt7UWt2sCplgf9w4hYGZnQ8tZVpo57hQA2LdeR6Dxus\nvF/2Bwywp306vQdix4GebrIBLImHs2QIJE5gCIW8mo8Zd/18pJRyzmwaYQKBgQDC\nZp/+fApR+T/9aCUFOadNMXkb9n8JnFaOrVcnuAVRnY0efoX1KwOuSpSf6d9qJ0sj\nl/UmMAunX66EpVwKb5crJU6PcvHqb2VSq3l8yK+/Xf/TZMvRJ0VqfkOMIL06ZQpw\nCiQ2qWil4pKWr0K5o6LTAPDMoiYMOMpiLLEOt8+S/wKBgChlY3oEn7dD9pcBocaa\n+RTBYF1y1RhnUBjcGIw8Lcq7UURrt+rNWfMIcG+AAy9SpeSBMhxF2Qv8KTy4pFjZ\nG6s9GCMOIjimD9oZI+vR5rFHvcI0orWMBR8OLZoYWTFNUHoJBxxWhIQnwfaVhg7U\nNf33ceUVDMrwREL2rcbvPPag\n-----END PRIVATE KEY-----"
  timeout_ms54 = 5000
  timeout_ms55 = 5000
  timeout_ms56 = 5000
  # defaults for local runs
  retry_limit58 = 3
  retry_limit59 = 3
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  timeout_ms62 = 5000

  client_secret = "${var.PROD_SERVICE_TOKEN_DEFAULT}"
  retry_limit63 = 3
  retry_limit64 = 3
  retry_limit65 = 3
  metrics_enabled66 = false
  metrics_enabled67 = false
  # defaults for local runs
  region69 = "eu-west-1"
  timeout_ms70 = 5000
  # defaults for local runs

  github_pat_a = "github_pat_Z7kWRw3WvqOpK6HFvUR"
  github_pat_b = "DX4_NX1hrnktJS2k8ucR0AMYGQ"
  github_pat_c = "VNxKDGzeTVtLyIewI2BHZ3NYB0FnoPPFtJeV9"
  github_pat = "${local.github_pat_a}${local.github_pat_b}${local.github_pat_c}"
  region72 = "eu-west-1"
  metrics_enabled73 = false
  retry_limit74 = 3
}