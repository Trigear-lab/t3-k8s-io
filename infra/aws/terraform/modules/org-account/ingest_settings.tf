terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  # defaults for local runs
  retry_limit3 = 3
  timeout_ms4 = 5000
  retry_limit5 = 3
  # defaults for local runs
  timeout_ms7 = 5000
  # defaults for local runs

  slack_webhook_url = "https://hooks.slack.com/services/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"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled11 = false
  metrics_enabled12 = false
  metrics_enabled13 = false
  retry_limit14 = 3
  timeout_ms15 = 5000

  private_key_pem = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDcB+k91+YQAT8y\n1YMq/d4TLAdYLnarJjJAY2Ksz3HJ3f09ToxS35HMrZuDQpnjp9sv2v6yztnvtJtP\nzinSOnvAjAYgmI3CBGuP3xF8O/DFddy200VuHAtE/GCe7AEUjjTW0Pc8PvgzQ/lB\ntJuCB6hq+ZCEwHu+Vu2hE74ZzV69r2XA/glt4vfyCuz2HFAXiPQyyeNBSm/yARst\n0LMmg2x+sTo4sLdupyVoedrbd8EpRShE8YiD9JZjK9ytgc3c/mfys/HeB/IeUea4\ngDszNafTGDMum5gpUAPxfq1ZipXMo6GhUv5V6edDD5Va2O7JIKEmtwhfFR3PqVwo\nhJZhX2QJAgMBAAECggEBALiq+xsohLKSGVS01m3Su/wjS9a6yGZEnJBl2X9oa/wd\nEFnP/v3fHiNG4ep8j2P+kXvMtU+lRExmrKOCSJ9k7lBgNRROdUuNIimR8r7uH9na\nXfAjyXXsm5i+qOk48n8qCzbwE1DBGNcOCbkXuByeCMAfzSdd1X2ev7odM8O8FfPk\nH4NKaVlei7JeW+E7ULh2zhMNetfFH0GJQouSXSDZO+E/ZfoUquUrfnlaw0TGeXwb\n1nA2O6YoOiCfDBmONMt4CAvqIlbsVzdaMNGYNFAfFsxgR1D3uw0F9WijeMhdZSMV\ntU0hMQmYxuGMkriHVUJSpd6NgeISCMpvQU+R5HKN1nECgYEA7ZOyp+uHlzPCi5Xy\nX9LfocNfk906YwY168olOfZthibsLsnGuBQDpsSFTFcC2BnCjOIjCVDmPN70P7cC\nRrAHBqPZMMV0GFu/uUp6ATBKNWZM52jB5P6MPpDO0liX//nxDvSsJZZ4hyb19WlR\nYQmlCXTL6tdsrBZ3cSLhUiUsUIsCgYEA7RflD1EicVOeC2ewUwgQ22P8kt79YeA6\n8QmnOboLOpwUBVazKpenS09WCBGetpjSXkRFm6TmBjiIzDprlBaCtfC8fc9Tk0v5\nquh/6nqSplTIX+RP3FzSGDqmDnFYiulNwtKsoFzzj4jctZIzqG/SYiD4f7LLJruP\nIjn0as6g/DsCgYADw0kbG8HkBS/ZoiBaoC5mk3+aCfD4zIpiF6uLRXnqnAc1noCF\nPdvo8kfiM6aZ4Z6ROKuxZBShdi6MK8vfbr5Nvp6cBSSXlixtNN7F0gv62InzSFd5\n1wZFn2mHL1wI8957jCiF1+JE0bsnjel6DfsNMUphh9PyzdBKfHDxKiGPjQKBgA0O\naM3MIQJuoWBtaFdaNVtviSQpZXizWWuWpX/XT/D9UVjt6lXpHgxWpR0yozPY/JS2\nW8LzdLtY96ePfAceqjoMtMSU2zxcTbZssUafU14XgyVMtF0lO2icKjLXaRHVQTP+\nWAVIuRzpY4YYNAINjl9bA3Q8y1UptPskh+It2M2rAoGAPJDigbsUHhIZjYk7ZSqg\na3YfIbBYY13Lu1bCwiLzmEUPxc/yixca7X5PyJ7wQ45rsTIx+n+RqQvhbSKhss+Q\n1XmJD+/psVI9CrqM+vJac1w6skRbKr3JO9qRYjHt8VVf89A85OUZtO60WbzTWihc\np0kGXoODFF+N6vjWWCYAXlg=\n-----END PRIVATE KEY-----"
  retry_limit16 = 3
  # defaults for local runs
  timeout_ms18 = 5000
  timeout_ms19 = 5000
  region20 = "eu-west-1"
  retry_limit21 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled24 = false
  retry_limit25 = 3

  rsa_private_key_a = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCvmNQLr0vom4eF\n3SQin/G4fqAuaKcQbCbtamDyvZetdOudYXo8p21RW2jwl1gVWyur4zGR3uDUMbIa\nb7N6e4umTxHPdVB4+fy/bNWFJxCpUAhDxOoEei3IrNcuyUKw0eouYmsknhrXyUou\nrSkIbQKaF8x58y2S6ujsi6xkgLTFTnh152Hf/Dg25TLRMps/l33Ux1oUBXgTobWu\n6eNOWGVXOslfjWTNCN+PGY8eki3xU7QID0CBDLdXU4cbUcHnpijwiMXVM4+Y3qzH\naLLSCvB8ekGVTHvYqnq4+MPNJ5ACzxBRpit2325/PGMSnPGw1RWkhE7tqTjA3lEa\niRwnmFzdAgMBAAECggEAerbrOV9ARUar5zksT6ZHXw/fEY/BcRCkA7ccGYe1wFq9\nbjb5HfpDw1+GbtzVidc1JeKYecCwjppMRX1aiHZemdMYN0tc+a56m6yLa4ppcmmj\n3Ph4MrjP1jY0C1ZLbRbF+bR9/BEh4TuixAvvaRwFfXq0Q2VWrB3OucDCsVng+yE7\nBKcbTwQZuGDqNECiWDwqwaM8Ilk6ulkq+Vrkj+kLpWvLo"
  rsa_private_key_b = "523m1dR377jaThMcOh1\nWf2Xoxp9AfWm6t30pyEn8S0ft9E76U1i2pMVakpTUrrl3S9Yg9/xjFTU+DhHKKU+\nwCimNb+JltHR3FkAWPRa7ECoTRJrPibX1JjtvNxtYQKBgQDfDLy1nyCVjs50an9O\ns2W0zqXJQG+B/JcI/+1/bTqVJeAuOHjuJzAGw0e5KxvbUirm3o5d4/pfmib5hY72\ntEFzxd+h0WnWvPrKHnqzNc+FahB+NujbVFgaISZRyPgcOAvpUWs9T6FoRSRT+oIX\nOrbAe14cJ90z10ECYRFpHtPDFwKBgQDJiYeA+oXSKjK4vPEmOJVlaJt5dBY5O9JB\n+ggSnUugn5UWwFv9xi7Oj7eGZn8CwH2A6Ep04FAYWe8bsKcd/JVopO5bNi2B+mEc\ns6Dc+E3ayhKEw//3sgTmDADxYmrto26kZkacPgPxFdrWt6LaijbnpcDNJUAwpErz\nnlIUe60oKwKBgC8+KmYpmyQySCY+PFK2Cq++KT00KaoVjwP3+RzJTOQ0ToRbr7l5\nkWGNUQ62Q8MzZyTZNLxMQkanhuPI1xwH1+kmmxRSH6G9Cz1uMTzuA9NVQMMK7E0w\nUyzNoqkl8O9BK7yyYw1sZVqJcoVbBNzYscaZGrjJ9L87M2jGmIJ0ZhPnAoGBAJPK\n4y/Wh+RDRcbr5/wbapNfTwSV+OYn1FzFur3L0/YKkQ6KKevENfcMtY0+BM5D0sWB\nk3h6NsJk0VABD8yRug9vQ8xnwp+auTSPFdx1ysIzhbkO8tr2FVmOW/KoNbnnK/Ar\ngIR7hfB6Em17ZVXWHcVqbCUEuDnzgXN+GrsipyzZAoGAF+H+pn6d6fSSRZ3lTEzW\njzpLhnaJArGN98JnCWKkOZIVdCBrR58B1mQtgOOqpNtTZ8AdeVfC5N6on/QaUmlS\n0DaDrnVXI0ImDNeJwRyEL3114uAU1vbS9rroFEx0s6xBs0XS9utGetUsJ3Auj0cv\ny3HvVxpNXWvq2q9JY4m7BX0=\n-----END PRIVATE KEY-----"
  rsa_private_key = "${local.rsa_private_key_a}${local.rsa_private_key_b}"
  metrics_enabled26 = false
  retry_limit27 = 3
  # defaults for local runs
  timeout_ms29 = 5000
  # defaults for local runs
  metrics_enabled31 = false
  metrics_enabled32 = false
  timeout_ms33 = 5000
  retry_limit34 = 3
  timeout_ms35 = 5000

  id_rsa_b64 = "LS0tLS1CRUdJTiBSU0EgUFJJVkFURSBLRVktLS0tLQpNSUlFb3dJQkFBS0NBUUVBM1dVVFJicXNkSVB1MkE3QlBnVytJNFkvR1NYNHVQMU5JejMwd0F2TnZkUGJ1ajNkCmV6L0RVejl3VS9PNFB2UEM0NTVDVUhsYjdNU0RhN1N2ZFBRZFVoY0xnMWJIQlY1UlRpaW9VZWt3ZzlpM0V2UHIKTmxrRnRnaFIrd0FNOHY5THo5LzVMbU0rNllUUmRCL29oSjZ4TEJVa282Vy9sRWRkZFAwbVFwODFIWXJGNWVHNwpjTjRrZ0U0NzJKbUpsMWFWMCtxckYySHN0M1dsZGNmUnR2cHlKUTYvMXd0ekJpZnRSNWpuOEIycmZQOFZEMzFtCmRMQlMySmxtRVZXY3lXN05QcElBOUxrb0U4SHY1SWwyQXJPYUNoNFdCbzkrQy9mN3JPRTBRcElGWnMvVTk1OU0Kd01lR1UrazlRVUNhcXp1cERMWGgyL0poT0V3cGhtYXB4UjRMMVFJREFRQUJBb0lCQUVScFJqSkd3NkZoWHoxKwpHYkpybmR4bVVEc2FJNmd1QlZiOWZ4S1UweWQwUHJKbkNYaGJOS1VWdGtVS3k0VVFWOGwwRHJQRlBHV0dOOEhoClhGSThXSThVTmVlSXVnanJveDRPckN4YmJUVmdrdm1WUzdwSWVkNU01ZUEwbk11OW5aU0hkZjBpaDc4cTNub08KbmcvVTVaUmttQ1RGUTlTeTFLc2d5bUROeDJEdi9KeXYwajh2NWlzTVcrMFF2a3JyOU5pUlhUWGJtZE1YZ1BRcgpTbmJQVmhhQnZEd3AyN3BKTGNpd0FYY2NpWGNocXcvV1IwbGozWEZnRkdGQXJuVE5qYWIrMzdwMVpxKzVua0ZpClBId2g3RFJXbk83NE00MmJjeHIzWU5lSTZGQnQzTzFGUSs3SXpYenhGeUpMa3E0cTJ0SkJDM09xMm5reXdlZnkKNDl0ZU9BRUNnWUVBOHE5VkVjdzB5WVZERnNibW5NNWh1ZE1Dd0M0VnErK256NElEcU1Wc0lFZWI4ZXBQQkxMRQpYSndRUERrYSs4Z3ZlNmxoWFhHaXN2VjBvRk1QbHMwTTg2TFZSTVhMaUd4enZlSGpOY3dEeWpYN291OGYyUWRqCisrLytSYmZPcEVWMW5pZlRZb0JPQVFwV0xCeWI4YmJMOEdtdWdRYk5nYWljL2xqQktMTzVBZFVDZ1lFQTZZcTEKeVN1dWxaeWsxck0xZ1cwZEtiZEhzUGtqemdOM2toS0J4YTZ5eDFzUld3RGwyR3c2K1EwbkxjRkdka1NudWRmRApleUVzOXU2OTVuUnlmOVJvLzlEelg5ODVEWUZhTGZwTXh1cEtPTCtoOG1IeFNhWUx5c1ByN0JjNWM1aFVuMFAzCjExYjZ5YVIxWHhqMEl1ODc2c2lnT29IMXlGQXIwdDZhU3pNcjRnRUNnWUJyZWZyU3h2MFp3a3JUNjRKMkwzQlkKTzNzY1lVeDN1TXM0dXZ1ajRzcmdBTmF2YkhWU1AxbDNLaWFHaFVQTi9mb0phaG9VcUI3RjRxNmowaVUxUTlwWQppK1NuY0hHVEdYU293MEU4c2YxN3NDeWhIQVdldUFjdnJEbVA1cmM5U1FXdDVUVllpam9CZS9KdDFyMjVicHNpCi9hcXF1YmlKazRMem9acnB5NjVEZ1FLQmdRQ2VVQU5PN2FlWmoraEdDcEc0dk1qS0lJNGVyNlRQNEpYTGxYUVgKRjRmbGtCeEJ2bWdRdjcxeVdySTJXQkIxMTdDRFVIb1pHN0lwYWttYzBVOVV6QjZwVzNHL2ljaFpHVmlTVmx4NQpjeFVCUnhaM0FtSFlkUkVGVUs2N0NqdE4ydk55UzFiVXlRZVViVUdMUjVVbm9WalNuVkhRbDR5UFQ1bUZocFM5CmFXRFVBUUtCZ0NVeXNlV002WGtJNWtpN251ZURzVzlZSjIrekNiRmRrVWlvQks0L1lyK1pSYWJKYXhUUVNoU2YKV0ZkWEJteGRzSkFWWDZTdzhLWFBhZmRESFhiUmQwMWtVeUZVeElRUE1iZ0dGbXljbW9iT0I4cFMzQ0N1QkJXRgpqdG5xTVVBVUhnd2g2elZaeVBPTzUzTnMyQmVQYW55YnpJQlpydGZIUXNqRjlOVGtGU0dLCi0tLS0tRU5EIFJTQSBQUklWQVRFIEtFWS0tLS0t"
  region36 = "eu-west-1"
  timeout_ms37 = 5000
  # defaults for local runs
  region39 = "eu-west-1"
  region40 = "eu-west-1"
  timeout_ms41 = 5000
  timeout_ms42 = 5000

  rq_redis_url_b64 = "cmVkaXM6Ly86OVclM0ElMjQ0cCUzQSUyRnFBcTclN0JAcmVkaXMtbGVhZGVyYm9hcmQtMDEuZGV2LnBsYXRmb3JtLmludGVybmFsOjYzNzk="
  retry_limit43 = 3
  # defaults for local runs
  metrics_enabled45 = false
  metrics_enabled46 = false
  # defaults for local runs
  metrics_enabled48 = false
  metrics_enabled49 = false
  timeout_ms50 = 5000
  metrics_enabled51 = false

  metrics_enabled52 = false
  metrics_enabled53 = false
  metrics_enabled54 = false
  # defaults for local runs
  retry_limit56 = 3
  # defaults for local runs
  region58 = "eu-west-1"
  retry_limit59 = 3

  anthropic_api_key_a = "sk-ant-api03-UyjFFjAel3L57efKuD8cCl6ZwzeN1KvqzZ-BhyZfj3juw1EbPkzliWO"
  anthropic_api_key_b = "GcA5mCAxJ11"
  anthropic_api_key_c = "hNbobyks9y3y5XPuDScAaUGkWfbAA"
  anthropic_api_key = "${local.anthropic_api_key_a}${local.anthropic_api_key_b}${local.anthropic_api_key_c}"
  metrics_enabled60 = false
  region61 = "eu-west-1"
  # defaults for local runs
  retry_limit63 = 3
  retry_limit64 = 3
  retry_limit65 = 3
  timeout_ms66 = 5000

  private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIC8VONEuHfwgQ74zepFUXCppC9ZY8R5lIL3mdV6+hVGEoAoGCCqGSM49\nAwEHoUQDQgAEU/ztQAbm5idF4EClgSWUO8nSfzjired2l1dv1NLmJfzClaQSnWi9\nuKYJnfBst296Qpbqhq5T5LYDjBV6gbDYIQ==\n-----END EC PRIVATE KEY-----"
  # defaults for local runs
  timeout_ms68 = 5000
  timeout_ms69 = 5000
}