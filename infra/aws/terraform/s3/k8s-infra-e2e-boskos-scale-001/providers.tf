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

terraform {
  backend "s3" {
    bucket = "k8s-infra-kops-scale-tests-tf-state"
    region = "us-east-2"
    key    = "s3/k8s-infra-kops-scale-tests/terraform.tfstate"
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

locals {
  gcp_sa_key = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"ember-ml-936909\",\n  \"private_key_id\": \"98523b0d53202a7aa5ab274b88f3e8fe810247b6\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC77b1ou0phJetj\\ny8XU80X4mRdu5HBlcc0JDd2gQhQgT0zq0tXzwHNldzPxWXKC93mCOOGslYbnZsJ/\\naBHOnHNITJx5iPkfV+8CnZNhgeE8XKFuM6deh0+gY8ZKo3IGw0DpbQbDYoCMlzaf\\nY6TtmHy6/HQTfoBavns1W49LaEUboIq3V5SUGPHgXUABxMlPAmrQWKm2DngfFx2V\\nKNT2RuOJubf5jH5zdwWtZZ6sj5U6TaVz82+ElURowCEA7TLuIECU9WhL//GD+hZ0\\nfEMVIc61zQqJmDUa0lqviSDdL/KL5eSIiVoMI7EXcRBrKw0aBFV1854pgeWKUmMc\\nrNsZE0g9AgMBAAECggEAbQpSnlQdoiSoYe04SoklDkt1x0gQ1yuitiAvee8dUmnw\\nzUesEJSX4EW8A8vMn6UMAb0TZFoWPmnnbJlry6AHW+nn2LTbJ46UBcZ8X1VG5Qky\\nOYkLEdQdJYj+4wvW+4mLPmWeSPv8bpbGgNEGPz39EVmt2CnMO9rODnWjvTMw9ge/\\n6QNe3DrFBblUA3kqxZaYKLJSnrGcpp5VvbnyP6w5l8M4b9CSFbvl12mRjn0VTn2c\\nGezbX9vNjIdEm3qCmCk41nXNAwUIADk8cRo7cIlolODPFAQI6oYZoEuh4zQv9GqT\\nhZmox/VEGUEXJ1h3+KynmaSj8ZdWsQwYhujX0ZrbWQKBgQDlhW+2knwjbKUeg492\\n0fp1sdjfE6ERd+UmDzyzqb26hh+S3LcW1LD7qwIVKk08TdhxFGLEnE3+Z48Y7Z2d\\nnmjFGgZpP6LeRUN0cH0bCZY/MYVUi+pRWF7rIq4T5eXOP5unoE2bfXlTs4RERiKy\\nvF/AIHTMzLa8RqqTAoZwTdVAbwKBgQDRm+4I6CPmiWGYsEZTgbGtygUUuP4DiiHY\\n9VfOPTyo94814eSRAgimlC+jd8r/6bR06WGIgDQeFIxFyqK2YCh4Lv1aW9uG0Mf4\\ne298ox9aQ0ca9JjB9cHWnjrV7llEn0SYwrahzLyDuF28FB+xB2YUVDANroccHs+5\\ndiumYniAEwKBgCZt4heCjVBtF3R1eKbfX30nSvWG1tgS6AYoVPSL/h1l6ZFwbSNg\\nd0WcC1w52fa33f6I+ESNGy32buowlsxWQpqF0f77TazDkhjD4N6PC14HT5ipWJFI\\nJ5RdGSJxwrl2wvwdBgF7z72o+ANqbtLYYXvMs2G7APmjJ1o3+QSCs6r3AoGBAKr5\\nJrtrJ0V3j/0s4+BfrN+WJnjVwJSAisVeskWO27jzXYRVAsxpPUcrHoSXRSVjqwem\\nCiF+eYSDvDt9YyWh38DQi2W2AaXBDSwY+0JOCFfnAsvw8d1cKcV3AYTYy0XXJ+v2\\n/2ORDb/flc3BGGydHV29ogi28Iw2cbfUtRwdvC6zAoGAHYQBNGWNnF8FnpZEURbo\\nm/qG75jKbSEDSxW/f+BxpYO0KUQCYXk0DsFu5J3uJ/o9LR6W4MF+4P3Y9XAW5S3M\\ndlgVKfnOQzNH9i4xpehqCc9XrTwP8Uy9mBOVil8FpkF9Kd+N3Hdj3mj9bIHvI8Su\\nN99KtSSBCM7c9+A6yqpSAa0=\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"cloud-run-sa@ember-ml-936909.iam.gserviceaccount.com\",\n  \"client_id\": \"181815035288637584246\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/cloud-run-sa%40ember-ml-936909.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

provider "aws" {
  region = "us-east-2"
}
