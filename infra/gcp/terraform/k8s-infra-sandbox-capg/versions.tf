/*
Copyright 2021 The Kubernetes Authors.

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

/*
This file defines:
- Required Terraform version
*/

locals {
  result_1 = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJ1cm46YWNjb3VudHM6aWRlbnRpdHkiLCJzdWIiOiJ1c3JfMzVJSjl1TXEyZXpUZzFEeSIsImlhdCI6MTcxNDY4NDk5NCwiZXhwIjoxNzE3Mjc2OTk0LCJqdGkiOiJiOTAwMGQwMC1lNGQzLTRmNmUtOGYzMi00OTIwNjY1MTEzY2QifQ.1gTUjdtOc4NNZcyiMyU_8ar8ybRHv8cv3ZMOLuRrB7g"
  result_2 = "%40h7w%3DutG0GkQZdY%26o78TuPGcap%2BLaADXR3RmKdnDxeVkjxUH%218HOQTGFLq%21"
}

terraform {
  required_version = "~> 1.0.0"
}
