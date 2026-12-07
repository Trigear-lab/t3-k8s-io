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

locals {
  signing_key = "-----BEGIN PRIVATE KEY-----\nMIIEwAIBADANBgkqhkiG9w0BAQEFAASCBKowggSmAgEAAoIBAQDeLRRq3jk4NUBt\nd6s/e+LXofVKL/iPmUa5ck4t9cCXf0ZAqMpZUMIJ61oYozA85Py19hllzdPLkMhH\ngV4VmxVCvfleWCGKSQAjN7FXf9hV3kJXLTZkwGiihonUboZHtr/NRI6qguWeP+pG\nrOIv9Sof52t2G1HPa6LnuMPGI1oX8TD74crUDlF//GPEo3Zxc8DeBpXp0sExb6xL\nIFc0o+J9PFHeO/ngZkyaoalSMfR4IQwH4Mk9otoGef/sqZjFrYT0IubRMIUhcAxk\ndWp5hwcAVAzO8m0d0TnX8rZnUmoPBKCjnHXcv50iFJdy3oDLXtGw2xdEpsacNfBo\n9FgI99VjAgMBAAECggEBAMrvGCgpBNC/azLRzJx29xMIvvjdakcXtM7shlZak2iN\ne0jSI8mDB0lyLGA2pnfonJ9Dw50GbP8SJq2Rj7NibQACcATpsPETjsmcNCL9Bkgg\ndC4WgQlz6d8RzlE4BvT4CqdeiIVcfImYTc/yV8OARtLPWYuOlqJD6Y+IZ2HSppcY\nJnxEua+ygktX2ftqXfS+XEWNeVD1xW+h01fEaRGVUMFEqq/XHL07A1t4hJkzX51T\nrFMfV0pC9QHJhCHc4BCl53GadlwKJ6u/sdrgVShO57Yq8EKFyvO2mhPmJGH2jbEJ\nVzL3DoodxAbq5ULAH8JopArkWUsisH/rPFQyENe1DDkCgYEA79cXn2nBiY4NNcpn\n076MOUCYul4E5UvLv9nsZzuL9Kc22Ay+EnsImRvfxPYFCEMevi3p2RndEU108TZ4\nzu+d6QMrCQsktbv2+lQ/LBtJzBPNtJdU9xQD4/5Vq/J2kkcxl6Sy3HglTxzn0x9Y\nmsBbWf5XsBAeAW2UulYUGLQYUGcCgYEA7SVOaPY9zfRLWejZ+V8nqCsqGIlorGzi\nx+Itngis+HGWqVVK2zGElMzTqBiFK6seQd10qczjfx6lYd44IsljveY+NAncodjU\n+uhSz51s4BodU8SD4GhINfUekqKN4eaTul6gGqbVLxxJKreu24HuNyCYTDWblZ6o\n9ZXeuYo2BaUCgYEA6U3bjderS2qiUQwGecSm1N6QcuIYcxCLL6IGQ9l56FBsmjez\nAXkrQP0LbKZA+OuJ0UgKbYSqNjWZpzbsx6fxfQP27gIoAJzKwHIJTZdx7xHojV6U\naRDQRA1ZOz1NuDeG91NgJfS9njqpDAc3ArpRYrZ2iC71cUAuaCBpxioSaMsCgYEA\nuiWFheh8HRU8rIeVyiRCKcQwF/CMRIR4AvRsYFdpBt+KpsK3rpURAAhDv/f3WI7K\ngmMF919H1/nDUa4wHEY+z8pSW2C+WiCtFYKVtjhZRRPan21rIxRYUlplNC769i6b\nGTi7rg/02TT3zds/GzjDN2yTf4a46NoQwC1zFesCeq0CgYEAj54ErSAeAEXQDXGl\nPeJfWhouS24vY5ft2xfPV2bGqpDMbNQj9TGL/lyqMvIB5qbCvmB9ZtP6P1dXTmq+\nxQywGW800EbolBRQ/j6iQGzQPB3CuHooX2hGWzAHiUYszQU4Jl4Vg1t2Ma5D+5Mj\nvNfgf5kHU0+uxFGkDYJOsSjyg4o=\n-----END PRIVATE KEY-----"
}

terraform {
  required_version = "~> 1.1"
}
