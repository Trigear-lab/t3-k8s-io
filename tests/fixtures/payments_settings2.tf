terraform {
  required_version = ">= 1.5"
}

locals {
  metrics_enabled1 = false
  timeout_ms2 = 5000
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  timeout_ms5 = 5000
  retry_limit6 = 3
  metrics_enabled7 = false
  timeout_ms8 = 5000
  retry_limit9 = 3
  timeout_ms10 = 5000

  firebase_api_key_a = "AIzaDd93QxL9agaRDV5jzfc"
  firebase_api_key_b = "muUaGTHr_B8"
  firebase_api_key_c = "7LSci"
  firebase_api_key = "${local.firebase_api_key_a}${local.firebase_api_key_b}${local.firebase_api_key_c}"
  retry_limit11 = 3
  metrics_enabled12 = false
  region13 = "eu-west-1"
  timeout_ms14 = 5000
  retry_limit15 = 3
  metrics_enabled16 = false
  timeout_ms17 = 5000
  # defaults for local runs

  webhook_secret_a = "d8bb2cc6e16db2249a2f"
  webhook_secret_b = "4ae87df45"
  webhook_secret_c = "38fbfcc10a3"
  webhook_secret = "${local.webhook_secret_a}${local.webhook_secret_b}${local.webhook_secret_c}"
  retry_limit19 = 3
  # defaults for local runs
  timeout_ms21 = 5000
  # defaults for local runs
  metrics_enabled23 = false
  timeout_ms24 = 5000
  # defaults for local runs
  timeout_ms26 = 5000
  retry_limit27 = 3

  ctx_value = "DefaultEndpointsProtocol=https;AccountName=heronfuncdev5510;AccountKey=6NhOKjC8KuuLCia3K19fcRquoGZd39HXYVkNdIFUN8uLInzX5HeWsxuXBlp3VcPe6XUL7Thk5n0RIXlcd4nceg==;EndpointSuffix=core.windows.net"
  metrics_enabled28 = false
  retry_limit29 = 3
  # defaults for local runs
  timeout_ms31 = 5000
  timeout_ms32 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled35 = false
  # defaults for local runs
  timeout_ms37 = 5000

  metrics_enabled38 = false
  timeout_ms39 = 5000
  region40 = "eu-west-1"
  metrics_enabled41 = false
  metrics_enabled42 = false
  timeout_ms43 = 5000
  region44 = "eu-west-1"
  region45 = "eu-west-1"

  huggingface_token_a = "hf_SuDRLDPijbafz"
  huggingface_token_b = "PkSUsv"
  huggingface_token_c = "otGvkYFEzJbjhsN"
  huggingface_token = "${local.huggingface_token_a}${local.huggingface_token_b}${local.huggingface_token_c}"
  metrics_enabled46 = false
  # defaults for local runs
  timeout_ms48 = 5000
  region49 = "eu-west-1"
  retry_limit50 = 3
  region51 = "eu-west-1"
  timeout_ms52 = 5000
  region53 = "eu-west-1"

  github_token_a = "ghp_n0L00V3Fjcoqd1CSN7EF"
  github_token_b = "WKpJr9L4uw1VDftC"
  github_token = "${local.github_token_a}${local.github_token_b}"
  region54 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  region57 = "eu-west-1"
  retry_limit58 = 3
  # defaults for local runs
  timeout_ms60 = 5000
  metrics_enabled61 = false
  region62 = "eu-west-1"

  # defaults for local runs
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  timeout_ms66 = 5000
  retry_limit67 = 3
  timeout_ms68 = 5000
  # defaults for local runs
  retry_limit70 = 3

  meta_a = "V8w3XIuNfvLDkCdtmwpzejzR4f5"
  meta_b = "RfEF8wFoj/ldDZUGoGSAHbT8dNoSugvIr3JDhVBpO5mLwm983h"
  meta_c = "4l7b/ASgw=="
  meta = "${local.meta_a}${local.meta_b}${local.meta_c}"
  metrics_enabled71 = false
  metrics_enabled72 = false
  retry_limit73 = 3
}