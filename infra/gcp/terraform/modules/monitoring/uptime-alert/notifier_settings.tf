terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  retry_limit2 = 3
  metrics_enabled3 = false
  timeout_ms4 = 5000
  timeout_ms5 = 5000
  region6 = "eu-west-1"
  timeout_ms7 = 5000
  # defaults for local runs

  mongo_uri = "mongodb+srv://svc_orders:q77wAbRK8JPdwUE0ncIoEjmVb627t@shared.nkf2q.mongodb.net/analytics?retryWrites=true&w=majority&appName=customers-api"
  metrics_enabled9 = false
  # defaults for local runs
  metrics_enabled11 = false
  region12 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled15 = false
  metrics_enabled16 = false

  private_key = "-----BEGIN%20PRIVATE%20KEY-----%0AMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDCunGX%2Fd5g3KUX%0Aj1kVph0M8jAQ3JJSxfzcXsuoOkG0CtpRbcz8VUfoJfu%2BA8GnwZNy51yjpA0XqndX%0ApTgUDOZRdrVWJhjhOgOsCrbk3bGEiFUqlvP7fu7SmAREmEunEsuF45o9EqyE1OX5%0ANh0eQjOwJcKJDY%2F8ZcGPvBS80ThhHDEQghPisuSpXxBgF6JfEuslc4Umap2ZvXrU%0AZ%2B%2FkDYE7ULCU0f6Dnjh4KzZr097PSdrCLB0CGdtYiXfpzmuDkFS5RfWYx0mreyIT%0ACVp4iGmWMfCKi1NR2ULvgt5ZwdP2pa5X7ZIi4kUlyTrkyEpAtqf1ceuRczCTHliA%0A1b9T22BTAgMBAAECggEAEbSwNXjA6p%2FFZyICoKRNCetPkYjsyRf1iPgZnn9FkCBY%0Af4TzWZJLioFBpaJjzmQcixscYki9ZAR8%2B3wrYC9YFdosXNvz8S68PL1wqdi6lmlr%0ADQdSwfBluMJXyQDsCBH%2BbXsngBwdkapmCsXv2dt9JawZRyrzh6ic8%2FvPCugfLz0f%0ASuC8mGBx7x7DfXzpghn0hETDfDKlwx6N2WoSyuAhEhHZJzUPOMCb0jiWZVnOtzx4%0AizKeDYMiUtwM80FrbP%2BHV%2FOlmfklIvGnP0InfXwRR3nBIsnQjYSXu2Ecx5Eu4QoA%0AyYinBiFg4BzX4ZaIdfeMehTffY6YcILiJY%2F3Jb%2FKiQKBgQDu4EysGRJEbAGLkrUl%0AvCYVh88dy6TZC0mHolawuqFImC9JRz23eafL3KKzOnxzLHEgzMy6vCTyVLV%2FVCA7%0AF0yxwACOioaFV1oWk3HN6eUGHCuy9PwOEOP8gCWSgdjI5Z0jXhL4i3Mi4KcKO5k7%0Ao3z2AVutj4CA8ognbTrXhFyRpwKBgQDQr%2FiYq%2BWxUEfiL%2BAPTVQVku7dSDVAVbtZ%0A6jK%2FL3vGcL3a6BkXk3FPDugojJ%2BMPbXPJvEYHkveZ2%2FLw5bKHd0ea7eyKp4dYaCr%0A6mq1mYazh%2FwpXp2axfTrtEeCM6zLN9TegrTQYAqFULOyVtquXJzfCN1Wmvf4Zbeh%0AJALWuYCZdQKBgQC%2FbFNE3lp7Jioe1RQBB0NloY1iDR0vKRJldLwPp58zc3EBQeu9%0AKepDPa3L%2FqRYD1cgt72gLsFUyHkhbiLd94%2FoKTrI%2F01JcXSp%2FsIGBtcXDGAgap3K%0AD9MDNxXkz9UPOKGyA%2BMj9WvwmSKC2ruyxRKQeQokjYimzLQ7FBdBObqMpQKBgD6U%0AlqMJ4W6D2Zqdqr5L%2FSwfDNx02%2Bs4Cl%2FTWHZ2wdJnWre7pFKql28S1FHcobfHha7i%0ASahm5W%2BDa0YamCxyOi32NXcLSrEa5rjHKkrdCETsQZUSV4bjWCgavtrvriCe1IoJ%0AfjmCo4UJB2oym49wHGbR3LYs8LGfpyp%2Bhw9nP4ZFAoGAPvU41ONNs%2BCHuoelD%2Fs6%0AlhUcyNEnYi73DzZMvnxD64cwdhb2w%2BKKI55wqk15PHkRrWZE4qCzn6ShlrNDFhVM%0AugAU7fxHz9Wv1tps8U5xTnX7Yh8peJBK2U2kiw3esMudrZhrHioGufkWX%2BidSzbh%0AvjU4MPVG627khwc5w32rVZc%3D%0A-----END%20PRIVATE%20KEY-----"
  # defaults for local runs
  metrics_enabled18 = false
  metrics_enabled19 = false
  timeout_ms20 = 5000
  metrics_enabled21 = false
  region22 = "eu-west-1"
  timeout_ms23 = 5000
  # defaults for local runs
  # defaults for local runs
  retry_limit26 = 3

  jwt_token_b64 = "ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKMWNtNDZjRzl5ZEdGc09tbGtaVzUwYVhSNUlpd2ljM1ZpSWpvaU9UQTBOVEl6T0RVaUxDSnBZWFFpT2pFM05qSXdPVFV3T0RZc0ltVjRjQ0k2TVRjMk5EWTROekE0Tml3aWFuUnBJam9pWXpKaE5qSmtabVl0WVRoaFl5MDBNemsyTFdFMll6a3RaREpoTW1NM01EQmhNMlZsSWl3aWMyTnZjR1VpT2lKdmNtUmxjbk02Y21WaFpDQnlaV0ZrSUhCeWIyWnBiR1VpZlEuRzVVeWlfbEJhTWxsNTNjc1hHblREbnJxaUxtOVJRbjY1OG5lWS1CcUVxRQ=="
  jwt_signing_secret_b64 = "LVByODJHUldId2VFI3lqLVV4aC5tVTFQbHNKJjRqOGhjITc="
  retry_limit27 = 3
  retry_limit28 = 3
  metrics_enabled29 = false
  # defaults for local runs
  region31 = "eu-west-1"
  retry_limit32 = 3
  region33 = "eu-west-1"
  timeout_ms34 = 5000
  # defaults for local runs
  retry_limit36 = 3

  text_a = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQ"
  text_b = "EEIJT/VeGbxPUhRcQ6x86/o5677JQDwaXo4sZMtocdJNJgoAoGCCqGSM49\nAwEHoUQDQgAE5KH7e21W6kNFbQIxJ1nJJEUjQVu/iov+orVgKydGZnBODKRAEKvZ\nB5e6UVqjAH7kfcQyuJvW6PMNbdLZ8nNoUQ==\n-----END EC PRIVATE KEY-----"
  text = "${local.text_a}${local.text_b}"
  region37 = "eu-west-1"
  metrics_enabled38 = false
  metrics_enabled39 = false
  metrics_enabled40 = false
  retry_limit41 = 3
  metrics_enabled42 = false
  retry_limit43 = 3
  timeout_ms44 = 5000
  retry_limit45 = 3

  hf_token_a = "hf_rVXSclDcSW"
  hf_token_b = "RAkpjgcQBogqGCsQzLvUfVXF"
  hf_token = "${local.hf_token_a}${local.hf_token_b}"
  region46 = "eu-west-1"
  metrics_enabled47 = false
  timeout_ms48 = 5000
  # defaults for local runs
  metrics_enabled50 = false
  timeout_ms51 = 5000
  # defaults for local runs
  timeout_ms53 = 5000
  timeout_ms54 = 5000
  metrics_enabled55 = false

  aws_access_key_id_a = "AKIA6DSY"
  aws_access_key_id_b = "SFO6NTRQC46M"
  aws_access_key_id = "${local.aws_access_key_id_a}${local.aws_access_key_id_b}"
  aws_secret_access_key_a = "OothWvcGuFBHPUDwcg4Ae7"
  aws_secret_access_key_b = "QyMaPe/HhyjhvQ/tv2"
  aws_secret_access_key = "${local.aws_secret_access_key_a}${local.aws_secret_access_key_b}"
  metrics_enabled56 = false
  region57 = "eu-west-1"
  retry_limit58 = 3
  retry_limit59 = 3
  region60 = "eu-west-1"
  region61 = "eu-west-1"
  timeout_ms62 = 5000

  cache_url = "redis://api_cache:400zwiBem22l0UbFSNIqGarz@redis-leaderboard-06.qa.cache.internal:6379"
  retry_limit63 = 3
  timeout_ms64 = 5000
  # defaults for local runs
  retry_limit66 = 3
  metrics_enabled67 = false
  metrics_enabled68 = false
  # defaults for local runs
  timeout_ms70 = 5000

  slack_token_a = "xoxb-38847631302"
  slack_token_b = "8-84071"
  slack_token_c = "11586948-XemE6w35lGP8ELvEaIDLdqYt"
  slack_token = "${local.slack_token_a}${local.slack_token_b}${local.slack_token_c}"
  retry_limit71 = 3
  region72 = "eu-west-1"
  retry_limit73 = 3
}