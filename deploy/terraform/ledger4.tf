terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  timeout_ms2 = 5000
  metrics_enabled3 = false
  # defaults for local runs
  retry_limit5 = 3
  retry_limit6 = 3
  timeout_ms7 = 5000
  region8 = "eu-west-1"
  metrics_enabled9 = false

  anthropic_api_key = "sk-ant-api03-XikK6CivAvx4VYDXYhOX1rgmGB2S6Rf40Y0gw-cLdt6or_EgOyvn2u0PhLRG5R1ZUz0bvBsxCprj0d3T1YkF_QEjDmz39AA"
  timeout_ms10 = 5000
  # defaults for local runs
  # defaults for local runs
  # defaults for local runs
  retry_limit14 = 3
  retry_limit15 = 3
  region16 = "eu-west-1"
  timeout_ms17 = 5000

  ec_private_key = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIFWRQ7iy0udc2kc64F7sSp2A6opLd7YfWzPdxu7f2GuToAoGCCqGSM49\nAwEHoUQDQgAEmSpKHVLhTI3aFXnD6RtKoDIXVGELxIoleCYY7fqkTxaIal2W4BN4\nq7YnXoVlgZO23K2prCK7CVujtIlrTbn7lA==\n-----END EC PRIVATE KEY-----"
  metrics_enabled18 = false
  region19 = "eu-west-1"
  region20 = "eu-west-1"
  metrics_enabled21 = false
  timeout_ms22 = 5000
  # defaults for local runs
  metrics_enabled24 = false
  timeout_ms25 = 5000
  metrics_enabled26 = false
  retry_limit27 = 3

  es256_private_key = "-----BEGIN%20EC%20PRIVATE%20KEY-----%0AMHcCAQEEIB32Mv%2B7sojXsrU3rN7j9oSh3VnmA1ib3vJWPNkQUPNDoAoGCCqGSM49%0AAwEHoUQDQgAEe%2FfhX3tab8yr9bPr8%2BcE18EcSh%2BWbP3GEARmdfmU2xjUzb0uRtlM%0A%2BUu0XkCFxuKmDQBU%2FlwIlVDjmtAa3vo%2Bmg%3D%3D%0A-----END%20EC%20PRIVATE%20KEY-----"
  retry_limit28 = 3
  metrics_enabled29 = false
  # defaults for local runs
  metrics_enabled31 = false
  timeout_ms32 = 5000
  retry_limit33 = 3
  timeout_ms34 = 5000
  # defaults for local runs
  region36 = "eu-west-1"
  region37 = "eu-west-1"

  metrics_enabled38 = false
  timeout_ms39 = 5000
  retry_limit40 = 3
  # defaults for local runs
  retry_limit42 = 3
  metrics_enabled43 = false
  retry_limit44 = 3

  blob = "xY-5Q~WcN-2wmCZ~t9xN4T2Uc2kLvO9wP~MdCJhp"
  region45 = "eu-west-1"
  retry_limit46 = 3
  # defaults for local runs
  metrics_enabled48 = false
  # defaults for local runs
  metrics_enabled50 = false
  region51 = "eu-west-1"
  # defaults for local runs
  retry_limit53 = 3

  mongo_uri_b64 = "bW9uZ29kYitzcnY6Ly9kYlVzZXI6SUU3NVl0UmxXRTBiaHhzMHhZUjZDRnduZTBNME9sMkVAY29yZS5tanE4YS5tb25nb2RiLm5ldC8/cmV0cnlXcml0ZXM9dHJ1ZSZ3PW1ham9yaXR5JmFwcE5hbWU9Q29yZQ=="
  region54 = "eu-west-1"
  metrics_enabled55 = false
  metrics_enabled56 = false
  timeout_ms57 = 5000
  retry_limit58 = 3
  timeout_ms59 = 5000
  region60 = "eu-west-1"

  chunk = "DefaultEndpointsProtocol=https;AccountName=statlasfuncqamz69z;AccountKey=lTN3GeyWKVNbcpj3AwWrgZVqVNiQDDwvu/b9HqNKQHfJouWOrIAKDUmD4jyrsz9eueIlWF2j2LK9CyaPN+P9oQ==;EndpointSuffix=core.windows.net"
  retry_limit61 = 3
  metrics_enabled62 = false
  region63 = "eu-west-1"
  metrics_enabled64 = false
  timeout_ms65 = 5000
  metrics_enabled66 = false
  retry_limit67 = 3
  # defaults for local runs
  # defaults for local runs
  metrics_enabled70 = false

  body = "-----BEGIN%20RSA%20PRIVATE%20KEY-----%0AMIIEowIBAAKCAQEAswJSBpDYkZNsleuvJ9QyWSYLna0wpk7aG4SgnODzDd4X4LJt%0Ajl2ErSGoYzyrDAGpGtwr%2B2laJmORSuOuwf0wJtSUHtwZTqfRIMYXjAQN9i4b7Oer%0Ajt4H6Fw%2FIzWR4oVDu2rmKv%2F9jhMBsRlaHEc53rBltlnosEkDRQrSy7t38%2FGdI0u0%0A8geXK4MqItPlCEG4Skhgcj7s5MDDdiaOGj0WhohslE8aqyc1wl%2FRdvsB760zxqaM%0AmBAuBOLolTdtQ8XCO3YJ0zXNoB3No73YUkqxaX1qpm%2FSzvu6vKx7X3c4fwmX9Kr%2F%0AS8JazJMsrjOqgP4387Qgwk97HdbUpaUqc5NXBwIDAQABAoIBAQCV0M5XgmhOReTu%0AACdCnTxaEhZMq4L43St7Nl%2B5jCa%2FJ24ydwJr0ObWg0HLdB3vWYBu42%2FH5R8228Pg%0AuncrEbx38xfYT%2Fq6Moc6968DVu1caLCkcCvL0RUrKfEJha8HtuK9%2BzSRLlfFzTBw%0ASLh6zD2pm1Y07EBrMWAUK3%2FKVKaKuPgshAd4ktZe9eoaekCFEeDPgQwgCNsJxZpM%0AyBqkfEr7tco28g53ajUmNM7VP%2FmHx6TySPW8HL8osIeknfg42xiEZd9U3drT%2FsJt%0AEVqpk3D1u9eYLzICaP6fRMfZAmhheAlDMTHUBJbujBFeXAqUxOku61ceF%2B7TiDr%2F%0AfUY6B4spAoGBAOF9YY4sfoV7tV22YtlqtQYX7WY7Shbzqgt5jJmLlIs8PkWTrtpK%0AGOD5yXL8km%2BwAOTg50jGb8ouxkgSfdA9mSjpN977DRzojmAliVmOoOpFALvUj4In%0AVRB%2BU%2BSIcUDHlNQl9iHzb1W3EVfvhqR0FQ7ZrbgjgIz9QT3t9i8tJbSlAoGBAMs6%0A603p%2BNkSllTSGFLUGFzaLPV%2B3wP1gEZ%2BUJPoUZMzi%2FLPAFiHz4K0Kchii5BBxJWb%0At%2FSrYBFd5DTWsVH6fFRlZCWdDPaDb%2BcDXtpL1TqACvrVEwjLG%2BPoVFPO7Jupsd3U%0A4kq80xjb5d8h41VTkB8edOKIz5HqsKgt7geRSNE7AoGAHRZVbUekEogAv1P1sGIp%0Ac93GS%2Fe9%2BPP5rX1Ce9Qbl1JwHf2NAq%2BoQe025VRbd3jWxK%2BWZjbi2Mvr3AQ2opQv%0Am61p%2FaOY72%2B4XgK5kwnpDA9WpuQmlv2H5ZbGL6bCJT8Znbw%2F4eVLKV1yKUvGrJQk%0A20ONO0GpJYbN0bVOmotSX9kCgYBf%2BD7N2EMvHtvmyh%2B6XXXzwwOgGn1t%2FSzKHTQn%0A5HlBLgJUcvQS2m9fpXxlqEOHp8cRbyt7WsJO8Sum2At8TvEPWaHlMTjB4Geji6%2Fr%0AHgxfR7%2Fnm18Vs%2FRDt566xOhuyb%2B4paMG8AwvnQf8SqBz1rYkO9mucDS1D0LE6IuS%0A%2F0SHqQKBgHk7BZ9Pz8uoptDyC0eSBVJDgKWFHyCgBrRADNrkI1i9wld7lJ8Gda4Z%0Ai5vVcaROSHfRQq62yXoU8dIJJW6X4GMYcjxg9ponQS9xFvC3hb%2BjMVTYtESSmsiL%0AHa%2F0IYOT%2FmWLotZqfbm05rCfYtJhwTGtexp04V38z7Q8FZagC1uh%0A-----END%20RSA%20PRIVATE%20KEY-----"
  timeout_ms71 = 5000
  # defaults for local runs
  timeout_ms73 = 5000
}