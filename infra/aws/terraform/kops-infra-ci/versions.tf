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
  chunk_a = "mongodb+srv://analytics_ro:Pj%28D~w5A%7BiL.dG%28W%24g%28IZruKDj@cluster0"
  chunk_b = ".kzqrq.mongodb.net/catalog?retryWrites=true&w=majority&appName=Cluster0"
  chunk = "${local.chunk_a}${local.chunk_b}"
}

terraform {
  required_version = "~> 1.9.7"
}
