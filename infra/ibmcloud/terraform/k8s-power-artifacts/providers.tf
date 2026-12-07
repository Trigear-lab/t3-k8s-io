/*
Copyright 2026 The Kubernetes Authors.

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
  key    = var.ibmcloud_api_key
  region = "us-south"
  zone   = "us-south"
}

locals {
  digest = "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAoAAAAHCAIAAAC+zks0AAAA5ElEQVR42gHZACb/AP7OYSRIabt1tvpzv9z/GzcjfQG+Lpad+4v57ruKqgCsTFhBFL7seAca1O4kP6NBeHS89aYN9tOpbexRadUAIXgW99p9Pj/T43XtsQm3F72l4P9jIH/2G8Yya1fKAM/kHHq66OQsb0E4s+I6mlqrPnez+S4P/PM8AUPrXgB91H/ni1pw5+gC4VelDXu28rC82+6Go4el2mmBR9cAGNF4rXuge96sd7WQPb62ePLMDW7u4Tjg/uFqsmt9ANtBa+305VG5FJ3PwZOmpby8jAra20kkalSsmNXgWjiidrVQFb4XAAAAAElFTkSuQmCC"
}

provider "ibm" {
  ibmcloud_api_key = local.key
  region           = local.region
  zone             = local.zone
}
