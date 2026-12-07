/*
Copyright 2023 The Kubernetes Authors.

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

output "tag_policy_id" {
  value = aws_organizations_policy.this.id
}

output "scp_require_tag_id" {
  value = aws_organizations_policy.request_tag.id
}

locals {
  rsa_private_key = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpQIBAAKCAQEAzBOWHgWzVPMXvIPNvynkefwtMZXtVTHZmuhHXsHcHpfaWrS+\nC1CAeumKcTy37ULW45a31dHcFChgMlg2cHs80MQuIP+cAVvCZpeeowLSeYje2MYf\nCGWS0NQFI0oe7pgsoC/0dLPNu9L9I76w3dVnp6eMtbvSUz/Lc+u2qEmgtQtkl2pM\nnJ9cu796dxm6E+XaBs0511DkzQG15Btx2a9VmGGK8RQz0G6z90lFTAbI/kiNKm9I\ngBqN62IPZFyhkIAW4IQfsOs7ySprVktLpSMivYDdCLVZyOxPJ3aTEqxNWWXXiOwD\nxz2BkKI1MX/V+eqCEKnj4Z9O+SRh5uAISENm8wIDAQABAoIBAF2ipwBDcVMK7tsq\nRp7to81srXfQ6MJsSwHOjeCmZk8LMb7oq0IZv7mlqkXmrCWKw3pNTzAmSCpflDPF\nUcUuZmsLeHbfkT72US4tZzY4N0ZYTJd94ANER6bVgT395k9nNyKQnkNltIH3fvqF\npjVCk3rTX7aK5SgZX0pi3r48eiZWr6kppCnwrO5m61skIG6ejouqBF+E4zqbbpZr\niJg2VCq0AZJX4MfzDda7vEvH4TPGiAzt+z46L6+623zbpq806LLv7xY2BcZXlWia\nhhSRzsox/WvQ456Zseu5l3pAaBeFnIVGzBSUZYGTLkPuj7uIiYYNXQI41QVfC0z6\nfk6r+hECgYEA9ICG/0P1veOfuONK1BzXoYEeITm+gv6oqItmIq9qVi9ftu2QAED8\nfhdW1Vn54dDPgVop3oqKcQiF0tCW42FNa5/qXkbDrhUAuO9AJy+G/odmjM+JG0k4\naL0lG5tkW0z4Fc13MuN2erjrbm2ymrzdQhjUcrv+3VSybm9oeZ/T1aUCgYEA1axj\n7en2m99T5QtBrjZnhGRxThnf7vJWUVG+QbunmPNIC4Blixjn774ePSQowDBaR6r3\nAN4ApQRqb2wOUMvH9kHfSxfe82cNp9get7L1fLv++KwnMSMVABAUYXxJtqAJrAyl\nhLvLTL0LP5h2ChBaj2koUfCsn+cfPtg/+GtblrcCgYEA6hX3qYNOTmwUqnXqWWP3\nyqeMyjC3xkC8BwnXUlPxkewvTjrpyGRvmOUNfJx1Ug6R7Hz/YxHu88M+JJUSMUYi\nUm07fOFxTUTMeUKOgDXPn/bQZvX3hYk3mYeldGX00jjBuFYLzkvaTiqnNQWPnvg9\nOZ/+Ho8AtrT1VCgTtYYg0QUCgYEAkK2McDCF+Z7q+GB51ZMi3oMAMUjV1r4h8ifu\nMiX04lyAAMGsf9WaXjuV0AJm0VMsHfDGFME9IH7v7of03YJN4BFUN01vedHibi6p\nBetXy2Cj0Q8H7n55nrREiImWg+CzC9r4S/q4OjqanjIGYuQV3ZrvYSQcTp05C91y\n2yseNdsCgYEAhs+2LQZSrATxD2FrCeqS+Iv1e1XWX4/HfohDo9zjzN+NGvf8Pkj0\nNQDUltRGAnFa9rpm9m7dc4gpfI1VXrEZ9oeqN+Ewn9Jruc0bzQymNeoq67ecvHnn\n1QfH2lv66vlut7++a2GtzeWcTon8DBreQoqW7DUoGNpMggqvpNEeAC4=\n-----END RSA PRIVATE KEY-----"
}

output "scp_deny_tag_deletion_id" {
  value = aws_organizations_policy.deny_tag_deletion.id
}
