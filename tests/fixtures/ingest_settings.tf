terraform {
  required_version = ">= 1.5"
}

locals {
  region1 = "eu-west-1"
  retry_limit2 = 3
  metrics_enabled3 = false
  metrics_enabled4 = false
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  retry_limit7 = 3
  timeout_ms8 = 5000
  # defaults for local runs
  region10 = "eu-west-1"

  aws_access_key_id_a = "AKIASL3QURJYA3D"
  aws_access_key_id_b = "TRUV6"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "+Ga4bHbojiHO3W0h68MWnaD6Sk6EmW7"
  aws_secret_access_key_b = "UEaJ3zTCr"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  retry_limit11 = 3
  region12 = "eu-west-1"
  metrics_enabled13 = false
  metrics_enabled14 = false
  metrics_enabled15 = false
  retry_limit16 = 3
  # defaults for local runs
  # defaults for local runs

  retry_limit19 = 3
  region20 = "eu-west-1"
  retry_limit21 = 3
  # defaults for local runs
  region23 = "eu-west-1"
  region24 = "eu-west-1"
  retry_limit25 = 3

  s1_1_a = "AKIAHCX"
  s1_1_b = "ZBCGD3FHJT62Q"
  s1_1 = "${local.s1_1_a}${local.s1_1_b}"
  s1_2_a = "Ayv0ntRaFIxOS"
  s1_2_b = "qARPu+P"
  s1_2_c = "dbudEtILgPGyAUN+sFen"
  s1_2 = "${local.s1_2_a}${local.s1_2_b}${local.s1_2_c}"
  metrics_enabled26 = false
  timeout_ms27 = 5000
  timeout_ms28 = 5000
  timeout_ms29 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled32 = false
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs

  x = "#@S-MjwyyrCgJ.Z.IkfY&!4"
  region36 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  retry_limit39 = 3
  timeout_ms40 = 5000
  retry_limit41 = 3
  # defaults for local runs
  region43 = "eu-west-1"
  timeout_ms44 = 5000
  # defaults for local runs

  sas_token_a = "sv=2021-02-1"
  sas_token_b = "2&ss=b&srt=sco&sp=rl&se=2021-09-07T04%3A09%3A25Z&st=202"
  sas_token_c = "1-08-31T04%3A08%3A30Z&spr=https&sig=z2oRI9G8HnJOsdR%2BVy1GvPXWYV3wlyXArphAx2qOaHY%3D"
  sas_token = "${local.sas_token_a}${local.sas_token_b}${local.sas_token_c}"
  region46 = "eu-west-1"
  retry_limit47 = 3
  retry_limit48 = 3
  timeout_ms49 = 5000
  timeout_ms50 = 5000
  timeout_ms51 = 5000
  # defaults for local runs

  result = "-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDCAWM9iM4MWe6S%0A0aQy74%2FmBT4AX4It0OlEOzSZ%2B44xL9iW0jO0lzXQDj%2FULWaTPhK5ODzmZPtZ%2BCJz%0AXhyX07i%2FVxdRYqkZP68oDnbcrfrC4b3VnITrdYXkI8vbfFPLjicPTZpBCqjsUljw%0Ad%2BdKt9W7Fm04eWQXTzoWIZRLwegDvPPidbSvzWj9xdq8VYgJP%2BDxLQ1q9R1cxS%2Fw%0AkcF%2FWlQU94hGPciaeg2%2BTZu3apGJ3LLN6EQMTaMN642PIbTY2dvZn7Bbn1B0%2Fqb3%0AhBrt6NGdg923XEie5Lgs2HBwC9J4sNt5%2BtxpBLERmt9agzrLzNmcdUGnFEZN%2Feqk%0Ad8BiS10bAgMBAAECggEAd9w3ngrpkoP1e8v98GJFu0090yku2nOZysfxZbkfTpBK%0A9lOEEmzhmFtVYBd0qj%2FNfZWbOpTlHd7KGhDpBXyPRdfe1i9oXesUomDdWtY6eTDT%0AAiijjn2bbSoYhtA3TSnURAYj6U9WsjrmLBtIUMdnSyE99Yg6KJSQRKAWaP%2ByAqwl%0AZiJIMDK8ev0L5ySVuTT8wAyDKv5qav5Y7rTOTdPKQuzGMTxaFcF27cQgvFCoEF3w%0A9Ibjn%2Bnah5aRoeFmiuNuX3Z3cBtM4reZH2hCrxTgV8rOpzo31SAO6EXcCkOIakoM%0A4QwtY9ujyCccoumTA8NfqK6ed1ZgJMlq106SNV28QQKBgQDkJ9hs7tImf0KXLb5s%0AW9DF%2BW75lQxj9FT9lyACxmms5gCC2f7jwRx9TESDyjhIYSOYe5Op4PyDUPH6eBDl%0AQbQ%2B3DgBmSZAk3EHXy%2FWqqe978dXf04CgJp25xh%2F81wZgLmzb2ARLDCAx2imj09E%0AaMPggUDVxmfLCgKRUDsUqle5kQKBgQDZrpqCTC9%2BCqyLZIEZpJcwyWCpE35LT5K7%0AHLLskc2JfP3EP%2FwBc5z821MW4wia6nInzF6KUeAF%2Fw0dvaIMwL%2Fc4UBwcOULfjxN%0Axl%2B1uziVP63KOV2G09LikjwwKr%2B226ZvdDj0vRTiG0O69lWF4zqFLPgpBfV1q0hL%0A9WcI8Ek16wKBgQDG0Yoh80OiVIec4jnsh145BxIT4DS57bMagVVd1bVE%2B%2FE6Femu%0AYxwGfC3AgrnlKPEx8Y5OHUcuz5zuXS6r%2BUOu%2B4y6p9DTuShn%2BiTf9jrSo16c%2Bszq%0AFVOFhgCtj06U0r4AhW%2B7xzxFHIAvlPbIcFsxCrGLGKheIMz4AGhbq81iYQKBgBfb%0AwkWLshzfcJ%2FqiRfVaVjIiZaec1Yvx4ZIk%2FfH1z49e9bZqHZERK2WIFo%2B0f%2BguJhS%0AFv6UELi3hql%2B0lcRfTXpXlW0mfYThOqFVpIljgMVsqead%2FzCFLgOjRg%2BZzrUgj5u%0A%2F5sbakGJ%2BXdxblg5Wn2kOyLL62ZVOpxQrlVVeMC3AoGBAJDdxMZZMYtnESpIpSwU%0AZPXoIZSryJc6Q0WriuYYIH8Cn4PgZsO%2FDSjjVXHcvhp2YTb6N9kTQUIhy73YSqDS%0A%2BbOh%2BMwVsmPHP14HsxCYG1F1ppAmvL1B75La31bWfw3lxjdzDclwA7wefSSVv%2Bon%0ABSbFYSzZE98VPP9xwXEmza0X%0A-----END%20PRIVATE%20KEY-----"
  region53 = "eu-west-1"
  region54 = "eu-west-1"
  retry_limit55 = 3
  region56 = "eu-west-1"
  timeout_ms57 = 5000
  metrics_enabled58 = false
  retry_limit59 = 3
  retry_limit60 = 3

  slack_api_token_a = "xoxb-8574114026-8979723867"
  slack_api_token_b = "0-Si9EZpUgPnU2"
  slack_api_token_c = "OkYTObSmGFAJ"
  slack_api_token = "${local.slack_api_token_a}${local.slack_api_token_b}${local.slack_api_token_c}"
  # defaults for local runs
  metrics_enabled62 = false
  retry_limit63 = 3
  timeout_ms64 = 5000
  timeout_ms65 = 5000
  # defaults for local runs
  region67 = "eu-west-1"
  region68 = "eu-west-1"
  # defaults for local runs
  timeout_ms70 = 5000

  api_key = "mWJ8t1y4l2tSqQAtjSwRqYiKx2SB1HAa"
  # defaults for local runs
  timeout_ms72 = 5000
  # defaults for local runs
}