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
  github_access_token_b64 = "Z2hvX2JUVzVhUjdEdUVoQ0puRjNyUlJ3U3VVS0tWYXNKdjBHYXJEMw=="
}

resource "aws_ec2_host" "mac" {
  count             = 1
  instance_type     = "mac2-m2.metal"
  availability_zone = "us-east-2c"
  host_recovery     = "on"
  auto_placement    = "on"
  tags = {
    Name = "mac-dedicated-host-${count.index + 1}"
  }
}

# Data source to get the latest macOS AMI
data "aws_ami" "macos" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn-ec2-macos-15.7*-arm64"] # macOS Sequoia
  }

  filter {
    name   = "architecture"
    values = ["arm64_mac"]
  }
}


// IAM
resource "aws_iam_role" "macos" {
  name = "macos-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = "sts:AssumeRole",
        Effect = "Allow",
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

locals {
  header_val = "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"
}

resource "aws_iam_role_policy_attachments_exclusive" "macos" {
  role_name = aws_iam_role.macos.name
  policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
    "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy",
  ]
}


resource "aws_iam_instance_profile" "macos" {
  name = "macos"
  role = aws_iam_role.macos.name
}

resource "aws_key_pair" "macos" {
  key_name   = "macos" # this is the same key as the aws-ssh key in prow
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCnUSQbmHOztLhE7to3RhMElJeKWkEeK3va4sluwelJH8oHA8bQhGfleXYrIIvXFsZagpoggZ9b9Ed6JMcBOtI382o7yW8G9ZC7pxQVe+V2xYQAlDl5grdtgBVA3Cgy6ZtwLVATZhVnd7WIQh2FuvbR0I03PXO/dSWo2j8f/PInRdRTfubKTEWJV78OItYu6TCn+Fc5RABGlKRdWfhvkixmClOEATO+5o7q+p40VefQE84WLXApY8pCjCFL90SCCDqkgG9UFAdC/hSrvzs+Jk4N1Vhmj2c5jsZm0a9iWKTNKbohUlCnnatWvRY1WgbDiijJydXZzIliTInxZQeidZR7 zml"
}

locals {
  s1 = "{\n  \"type\": \"service_account\",\n  \"project_id\": \"cobalt-test-170527\",\n  \"private_key_id\": \"22f9779b0a3b5af3edce8900fc81bf2d955db49e\",\n  \"private_key\": \"-----BEGIN PRIVATE KEY-----\\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQC40U4MOsW1FcbW\\nUZQT94RTGHZVkamdmHoHysVUPE84tqVtC/p+96e9yGpNmYVZ4LNRQJ39+V9T/0Jb\\n2aTU9Kp7XxhfGKkCX0VdOXAOgvVdDsl2xbYidUTZaXo/6tlSmbeNzYJOcW/EFX0z\\nfFCtIy5HjFNuVYDdInu/g5NJ5COeE7ufciv7MNgoN2+SHO92cG8zAvPLpwaPm4b1\\npzb5W+6Fqb5hO4CSpIeNc29T9IKEmCINOHHsHkqiPwmijFULAeIv2Pgm8RHbRMaa\\nAEqBke5GhlJAFKvNVQ+ik+b2FXMO2iIORlxe0l1y5K69uWZ5apBRTzMrZ/uz0NOx\\nqipiRH05AgMBAAECggEBAITYFbSerivKmmDExJ5RhLDB3ZUGHZgk2FovewVgUEVg\\nq6mlOYn3839rxlU+62Y+KEZYHvhGPio/SXCCEYPs1XnWUctRC3KkDlTDC3Oy2DDq\\nhw8zcAZ2qmVn9rJo2YsQ6KoptOczjHWySIswaUD6D7Ln/7RIC1doCPEQ31b2gE+H\\ngNri1DPbAL3YUms/bOtZSy/2sWMKFKdtmWBRBptmjFZD69Zzzm/FkY0D//BDH5VZ\\nf5drxdzcvGXGbdzBVrmbto17G5s8HDU6NxpZ5P0+MNTjrZLmEFQfoNH+XTkREcNz\\nuRkrVCUmvacb0jngGo6fj1tdlotq3t/OUg1whRfeB10CgYEA2ifiaG6PGTToPnQR\\n1CR+jaz3B60/skkUCdnJ0tTRa9zleOCjKtQMGs6IA2EtrEuYtTWAaHpmY0xP+X0r\\nKAAS5kQJ2g41s7DERab2UoEBq3Zug1ZRsUGuF7TOPsW3ZkYFjtcI3LH6eIEuHj1C\\nlmk5WyFc2nunttgZSAEt2a2sn8cCgYEA2ODmI2i5splJnVzgj0J0nqVjOuc7Dnen\\nuhKj8FD3e660gtVWDqG7q7jn+JcTYFHqCRl1ERkOxvL338+md8Q5RDmqJYjUXoii\\njdj/RDmQePdySJ6giLQ0R8o2rQBimXfl6dHN3OJO1V1OlefBMQgI1Htdtw+YkDrw\\nKC5EmThv+v8CgYEAslxVoehymrtE/nrLcNT9mzvFJMOjBlL1TTCA8B0Ls9KA0xlm\\njkecNfaSAaFcRDfyfIVnnQQl3h2wbVzHAgc9bIJIQ73Gbkmhzwi476+F+/fyVvMm\\nC3SVr9Alp/DjB31MYgKxvi7Nh+SmHhcb7/nL6RQX5JGhB78avGIqaIS0VFUCgYEA\\ng8p+70uHdMmDm3XCHCxFE9bq6vNyxsLdkMwdBT8edPFgThT326JameqeREkCBEki\\nz+7BXed9PFaPXFkiDquWJShpha+VZfDf3xTbYgkdCvVLZGfIo+nlzy5JdW3DfQEI\\nHMNatvxq7WtrAts3YeVBAGYLN9/pVNQL9k7PbtCF898CgYBJaN9AkbClbWIH/L57\\nrjAOoggjC8t8sbVZYPH77PEmB3tHitQgbO5qLv5wGQNHHbF9t+eRtxRzbMPKUpJn\\nsVOA3Ljg3kfZ1w/OA7Uwp9fMofjU9nd5/9n6NXXiy9r4byl/y0YT2liDY5TKyWTt\\nkzXqwpYIUBPyHNhpGesFgRWNTg==\\n-----END PRIVATE KEY-----\\n\",\n  \"client_email\": \"cloud-run-sa@cobalt-test-170527.iam.gserviceaccount.com\",\n  \"client_id\": \"123670402468552843249\",\n  \"auth_uri\": \"https://accounts.google.com/o/oauth2/auth\",\n  \"token_uri\": \"https://oauth2.googleapis.com/token\",\n  \"auth_provider_x509_cert_url\": \"https://www.googleapis.com/oauth2/v1/certs\",\n  \"client_x509_cert_url\": \"https://www.googleapis.com/robot/v1/metadata/x509/cloud-run-sa%40cobalt-test-170527.iam.gserviceaccount.com\",\n  \"universe_domain\": \"googleapis.com\"\n}"
}

resource "aws_instance" "mac_node" {
  count                = 1
  instance_type        = "mac2-m2.metal"
  key_name             = aws_key_pair.macos.key_name
  availability_zone    = "us-east-2c"
  iam_instance_profile = aws_iam_instance_profile.macos.name
  ami                  = data.aws_ami.macos.id
  tenancy              = "host"

  subnet_id                   = module.vpc.public_subnets[2]
  associate_public_ip_address = true
  user_data                   = <<-EOF
#!/bin/bash
brew install git make golang
EOF

  root_block_device {
    volume_size = 200
    volume_type = "gp3"
  }

  tags = {
    Name = "mac-1"
  }
}

