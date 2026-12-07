/*
Copyright 2025 The Kubernetes Authors.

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
  private_key = "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDES6sjEHzf7Fhy\nDX57WTDYtNxKzb74Z8lyQ0JmskP70r6RuHrxZGo6McnKRPhvtE1bBlakKwatVkBP\n1fVJCBErbWptHFjwVKuFOsWBVozlz8FQ0N5yY6I+cnna7W6cgFg1FHPWQ1GXM2Pe\n/lU5XY+uyjjsiveBp8VYD2JlJMBzXNNgANPacWTsk6NVdsKZgQ/SkSBQcfqbhnGG\nSCMZUJMRXHaBalPkLtJikGAEaRBGYkyd1c/fVEyH50dH0jhP/D6Y7imzmFmJ3D3s\n0p2rvB8f62tHaT4Irrn4J+HhLVlajUvZJ3/2T9gOCVKx/tmsD92MvcqdTin5pXvo\n8FfOuHN3AgMBAAECggEAOy0ImZiF3MeWXkO9Jphbxmi3pIFkGeTH8P9fzC/fmNIO\ni0WPIqh/8a1CxQyHzL0ROOivQ+yIpcbDuo2o1WxuKKZimCQcl88eqhpuojAiZ8F6\n6M8e0GNC7Qp7u8kqOFnkvZO93BENTsS6TeZkcNfI0gu6n2zBcr/OGV8B7bXnop8J\nGuuVfNNtloxAafE6/sdOuMuBVOf3EFYNUubEUaWF4b8TKuf6NgPU8ZK2hE+Itkc/\nypZmO6a30ZU21ZfY+wPSgYF+GRmtUCHU/4/8wQp1hlUfV8ruEYHQiIflgfm8a+kv\nIEswvkA4IbRyn7HeZywigHrgvHQ4rp0UEKsgFHpBaQKBgQDiv6qyN5vSpo/23MR4\nyCCbDZpKcJAyIncTS86jq+FH76S7nmSWqy0wJ6NiEPj3nePjDRRceI6f0PoWvx19\nU4PHW3eUJ5paa3IzmixZ23wUgZFewtLQAzWgBtYIXC+Nmslof+vpOsrfyUah9TJ4\nruU3LPfJ/CEdB/kjG3ZidjyTlQKBgQDdnksPeja72q1TbOw4yqyCgMDaZ4Dp6YDN\nRjMsx5Tm7asSXNiooifH6wjgDs2mEKi6/fitfS0blmCErpxPqV049mD2ncJ9nJrS\nyD0FQS8z024ShLAPtiYvqvSOQF2caD4quZEytVbWHSERbIvtZSfu3Oyjg1/a2k0W\nh1XZaiCn2wKBgD9u2zPsNp1hl1i6PgSECAsYbRdyEgTUe3dcd7x18xoKwozyLLWx\nwXx9OknO8bdj5kK4f/+2gj/XWH9Qi9Fpsa3turApvBabhGFHOi0RJ88cyCw4WH10\nyGWyQ+Im1+7HZJzlXHvsxKCCUE4yqCH224zp+Y/6BtF2T44wupek+CFZAoGBANKH\nt6KiZTCcEp/4D4f78VmgWpSgUvTjX/qhv6fAiZG/Ig61qRS5xrTCcJH5Ph+OH9xT\nvFODYMCeYF5rSg7bQ7YDSCW/xK1zghjPJDjDrcW8CwsIhgDG9wu9iclBGCynUrdf\nxbG4Vx/cWDenOF5zBDaEJUFIYl0TmLvYIRQDH7aVAoGBANJZ38vCZYc2bgpOO9If\nQa0TpxJfNbe0t73+9j/azb+gGjTxPFSGOJtoTBaCSabH8EC3J/dfs9mTX1Duqunz\nMQi30ctF0YXzWRBA1/2NkGzmtpIWbYtsyznLC29ebjOqj1pDODq8DFCtmB1T/dSQ\ndTCFsYUHIGWYFqN0GulB71eI\n-----END PRIVATE KEY-----"
}

variable "resource_group_id" {}
