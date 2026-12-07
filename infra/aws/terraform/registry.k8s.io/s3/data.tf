/*
Copyright 2022 The Kubernetes Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

locals {
  signing_key = "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDStaxXME4UIeHo\nt9UZuxFQ3uzkuqW45c6PMLK/nEVedW3IVGUuEED7HisoJQrcvY1YIBdF66I0eiWe\nuZ2+px9Qk/m5tgISHZOGzczyi79IShotGGOZxkj4aPIzq6vK5bkULKUCUCBinYsR\noO3WJcSs2ls+U65UKvya+JaFmTazw8UlnvIJ5onbRQ+6vk1Qy4avmXuQ0tYEjeFB\n8QG/ecZi35gHrTA/kR6BUzlC6XZ8dcAsS+HHprArNRK4E1Q/2cMkPlfo9BOjk3Eb\n4fvTVejnfMcVCCHdUuDw9jDIH2aBVMUVPzfXDMDGUAI1uNfvzQCQrtVdnuXeCnNE\nulT0myPLAgMBAAECggEAfDkI8poS3gGfuuBuLO5BZikXBj4Xp6ssHPT73MUXjHm0\nkE9ZG1APzzxY+yDjh4Hky5iXv+wMQ93jQfFyU00ZxBqJNnhcPivbprS76B6FVewC\nBKYFSkpBCNpuOBI0hLjsZT1wxq1QenMg4vK6ZO79RV6yPkt9UjfJlt+Jdhf+zPlC\nvcSGbwhGmgq6UeeYHDcslj9da8IvzsaBl7PNs2cLcR9iv89vu3VJoaxUp/dN7qk4\noqFp8LMH8JVWJj75NjirFFaceO3oCyLphuoqVlsb+f3TgdgNcEOjlMT1ExR9O1s2\nrvmolZu3g0WOZYDFBqAganoKnGWaeXsRKKjw/dkuSQKBgQDxDQbgSmN9Nkf2TU3+\n993UVTxr1KNL3C90AmnW/l7V0rAQSsKIwe3tttMxquQgQ8afqn30tWS2q3+XOVP+\na68eAl7WIzXRv0OLP10NiYM36NzVtu9hGKlB3cnQjuw6hb2MnRwdeTLDYus70PHk\nlghZPx+tApQ5Bu6JRuzCoKKN/QKBgQDfxvFewyvX6GkM94OFS9IigTDc9gLssknz\nX08oG/kHr6H6YeWrB5X/gj8OHkXEOQVfacJXJjHiC9KC/dr8+4SRa6xIyYYk1mlZ\nh1chvZywauJ0px9MIfP0+2Icp09US4VloRodX3kMHF1qewTOKFbCG/XWL79arhye\nZlgDR2n/ZwKBgQC6Kpxv5yPVVXHYiLW/QEGjtry2bwA7G2/OwfpqIASwUUrHGmYJ\n5vTSDcwoZNpRDOc+8xbaQqno5qTg71aufQ4/OAd0jLcJKhWJWsOMK/Ma4A6GRAW2\n0KwQAbHXEDrjq9zL158aKDuLaT9R8DqRl0oVW0okfYRqUq8xeIRsgFFrJQKBgBfl\n8CsVnt4NBQMMf/BBW6yxrV07rK5IkBs8p4B6FEtc12idAeEVC1DhQQip9Ptyt38s\nFUQnYRZp+s5ge/2egtbg7+JKG1hdyZx1FroUvOIeWBbrLi18Rsh3/E9hEtjGw/VJ\nkjdm1c+US+muP6IgrrtGLyfzq3TsuUO1XFrlSo2rAoGAXq/lzHGDtNUcfWAMsHWW\ngZ5rGvmpis6EvDzamljgWphfUaZFXmZviBl9l1KHaBcJAmbSPO5FfOZwZPhWbkvU\nLV1v7u6giaTLo6UVzaU36pkt+pqpeL5dvcHQ4qWL33DZAvffaiONR6wNXEODpAkr\nO0QreGsKvKEFu50V32bMbz0=\n-----END PRIVATE KEY-----"
}

data "aws_region" "current" {}
