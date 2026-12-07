terraform {
  required_version = ">= 1.5"
}

locals {
  timeout_ms1 = 5000
  retry_limit2 = 3
  timeout_ms3 = 5000
  region4 = "eu-west-1"
  retry_limit5 = 3
  region6 = "eu-west-1"
  metrics_enabled7 = false
  region8 = "eu-west-1"

  azure_storage_key = "0x3R2PjkXGlvklyUhPsxEeiUg8Hx/hWwWD3o0Ue8pkJPop2PtljoG7hVOCaSqt4xmhDLiBmmC9+8ee7qXvO/dw=="
  region9 = "eu-west-1"
  metrics_enabled10 = false
  timeout_ms11 = 5000
  # defaults for local runs
  timeout_ms13 = 5000
  timeout_ms14 = 5000
  metrics_enabled15 = false
  metrics_enabled16 = false
  timeout_ms17 = 5000
  metrics_enabled18 = false

  x = "glacier.cedar.marble.raven.8176"
  retry_limit19 = 3
  retry_limit20 = 3
  retry_limit21 = 3
  metrics_enabled22 = false
  timeout_ms23 = 5000
  region24 = "eu-west-1"
  retry_limit25 = 3

  mail_pass = "MesaWillow7420%2B"
  retry_limit26 = 3
  # defaults for local runs
  metrics_enabled28 = false
  # defaults for local runs
  retry_limit30 = 3
  # defaults for local runs
  timeout_ms32 = 5000
  # defaults for local runs

  metrics_enabled34 = false
  retry_limit35 = 3
  retry_limit36 = 3
  region37 = "eu-west-1"
  # defaults for local runs
  metrics_enabled39 = false
  # defaults for local runs
  retry_limit41 = 3

  payload = "6XvNeBAI3NXB468RUbzeF8LliOuVyemQ"
  timeout_ms42 = 5000
  timeout_ms43 = 5000
  metrics_enabled44 = false
  metrics_enabled45 = false
  # defaults for local runs
  # defaults for local runs
  retry_limit48 = 3
  retry_limit49 = 3
  region50 = "eu-west-1"
  retry_limit51 = 3

  installation_token = "ghs_u3K1jg0PXTUUTvgw7D0WmTRCdcGI1Q2Vbbvy"
  region52 = "eu-west-1"
  timeout_ms53 = 5000
  # defaults for local runs
  # defaults for local runs
  metrics_enabled56 = false
  timeout_ms57 = 5000
  region58 = "eu-west-1"
  metrics_enabled59 = false

  slack_api_token = "xoxb-968754723865-9609981410838-vSvpb24DIcCbXdLoRWislXBZ"
  region60 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  region64 = "eu-west-1"
  region65 = "eu-west-1"
  metrics_enabled66 = false
  retry_limit67 = 3
  metrics_enabled68 = false

  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEowIBAAKCAQEAx3LSOqjqDvqp4GNh8Ri5gJMW3Z8IPlGq5PyVQuHswoYCBcEx\nPQesy673gXwZiNIO/wkxt4yXPW+KvtKdA6EeEnBqFVat3pJNaaGLE8JNh7jsswdU\nH++tizuKiWtfnHA6Mtu3Yz8gzNdwo1EcCJcBh/A7PfgVo7+ch/uCN/SFUIwGYO2B\noDNLqj6/JiNbTdiANf19JuFj8y8fPrEdg09E6S8uFSsPKc0Q9Nc2rNZllF3KZzOI\nzuG9Muwcm09GEzVSXwtqEQS0fNAuM+gxba1E/knIvOCL5UFew7CYZ1kWXpioMMB/\nQAad6MQ1HPqBBc4JyJ3MFUdpBWWB+gipa1mvRwIDAQABAoIBACKIQ9P6OQQ87Dq4\nmlWXFU8oqHXYuiGoHDGndeRtn4OSljkO2QqbEJT3h0z5AqbIz+XiXqRMCEePz3L4\nnkzpkX5ZzlRBfLsjk5mtaZoTMz9Dil/47dzVr7OCrJrcZ2J7n+f8WMUrQe+VgaAV\nRAhMtOwncOpq0LxYSa7Vohc0E/z84zuCXg8rOmusIZ7h5M+UG3dhehAR7GkixqOU\n4A9dhaELG+PcxWjrtqwcSYN5IMAo5SChbvlj/OaQ3kdoVruRZlXX6Q8pe0Ms+MQ0\nr8sWgNWc3YdHZbnEiUPqnN37x7iCaRLM+C62s/LWN+Q70H+lwmFYxb6bSPNrkK+m\njMmT1okCgYEA6BT9xUX14XhkYJkkVG9rot5Cz1V0Wp5c6F+DB1wFzNQDM0TIOJp/\n7yZIEe1Wc0Ip/zS1y9+VKNciPXgZcH1095hcWZIKw9M5rQ6R9K2S/4YnHXr1GtO5\ngtfjX5uhjgNKMedCA0XEnv1Iqt4070lfZkWRV9Ci1eP9P2ioaI0JW60CgYEA3ADc\nxYuY0Z3ipIMgG7Rfkz3DQ8TWUWPR7RbTlGwP+9OMNDuDdIn/JdOi5JcCxd6P/oL/\nss8PbrygLq53MMGVoE3ATaJ/bJNK1gn7kIZLaTnUIX8hIwayDCV4a3oZXSsXMmsz\nBJ1DiZzmFE76KkLBNiI2mJr7tyUBYRxS9H8XlUMCgYBKt29X0oUteKAARW1fzZs+\njQW/UEisX+2TViSN+v9XCS6ak9tN9deYO5/aPammY7e3lNWudCXGRzSby42NHKbK\ni3+3yn+yuc8IuvccacE4iI0RPaOpZl6EFFL8VdN2L/L0C/rBqPV7Jhn+AJnUK7AN\n8fmv5th1ufevMVd+iWFo5QKBgAC9EACpw02Q1h3vQsBVDq0T2//yPTXwu9er5/Hr\nmvIhd6sFOB/ABtc9qqJRz3SSlrEoB2u2PjsE7xS5CTVksPfkyux3yy22IN4vEmUd\nzksAIrIqFxZjA13/EjRqKIOjjWRh773oOT3RBQS0byqNJtDjtIM2ofmvah3FVpHz\ni0S5AoGBANYsVz3M9Xk6suLCTJjFcnv985mGhFhbZdcNsp0whK60gdlnAq1taI40\n9568gEcELvv5Jq1tq0u+H0Davx1EXVo2CFzbQWToVjVLsyFZSJuydNTqlzZO3riG\n3DfqfWq8+Qg6KVK21lRq6dtw/Di5bvmitu8WEzAHsh4PF/Tfba5j\n-----END RSA PRIVATE KEY-----"
  timeout_ms69 = 5000
  retry_limit70 = 3
  timeout_ms71 = 5000
}