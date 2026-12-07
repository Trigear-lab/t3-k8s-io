terraform {
  required_version = ">= 1.5"
}

locals {
  retry_limit1 = 3
  region2 = "eu-west-1"
  retry_limit3 = 3
  # defaults for local runs
  retry_limit5 = 3
  # defaults for local runs
  metrics_enabled7 = false
  metrics_enabled8 = false
  timeout_ms9 = 5000
  # defaults for local runs

  openai_key_a = "sk-proj-lyM8uXGXp4_wq9vr8754AvI8ddOfbo1VZkHf_npkAM2YKc4ay7UnKkq7fq34LXKa2qFkwBjx9YT3BlbkFJXYoiKYkobT27se8kvnE4u0jc2MNDsrXiyIY-DEzqQiMG6CkJU_W"
  openai_key_b = "bqm0jE2yrhzIM4s_Job5P7D"
  openai_key = "${local.openai_key_a}${local.openai_key_b}"
  retry_limit11 = 3
  retry_limit12 = 3
  # defaults for local runs
  region14 = "eu-west-1"
  metrics_enabled15 = false
  timeout_ms16 = 5000
  # defaults for local runs
  timeout_ms18 = 5000
  retry_limit19 = 3

  # defaults for local runs
  region21 = "eu-west-1"
  timeout_ms22 = 5000
  metrics_enabled23 = false
  timeout_ms24 = 5000
  region25 = "eu-west-1"
  timeout_ms26 = 5000
  metrics_enabled27 = false
  retry_limit28 = 3

  blob = "rediss://default:Xo9D%24fU%241ab%5E2qQI6Hwi%7CB2V1V@redis-queue-02.staging.data.internal:6379"
  region29 = "eu-west-1"
  metrics_enabled30 = false
  metrics_enabled31 = false
  retry_limit32 = 3
  retry_limit33 = 3
  retry_limit34 = 3
  region35 = "eu-west-1"

  azure_storage_sas_token_a = "sv=2025-05-05&ss=bfq&srt=co&sp=rl&se=2027-07-19T02%3A31%3A18Z&st=2025-07-19T02%3A30%3A31Z&spr=https&sig=6E3bTFAelEkq%2FBzDsyurLP1Nzoe%2B68iH4b"
  azure_storage_sas_token_b = "e2DgCIexM%3D"
  azure_storage_sas_token = "${local.azure_storage_sas_token_a}${local.azure_storage_sas_token_b}"
  retry_limit36 = 3
  region37 = "eu-west-1"
  # defaults for local runs
  region39 = "eu-west-1"
  region40 = "eu-west-1"
  # defaults for local runs
  region42 = "eu-west-1"
  retry_limit43 = 3

  region44 = "eu-west-1"
  # defaults for local runs
  metrics_enabled46 = false
  # defaults for local runs
  metrics_enabled48 = false
  # defaults for local runs
  region50 = "eu-west-1"
  # defaults for local runs
  # defaults for local runs
  metrics_enabled53 = false

  buf = "UuX8iSjiYkTRh8hLvD2gLjEV5IEdS0sJUCm7ULfFd0na1HYLKN5fGfMnoFTLCxUHfYgAzjdYKSaQ784rNeLDsw=="
  metrics_enabled54 = false
  metrics_enabled55 = false
  region56 = "eu-west-1"
  # defaults for local runs
  region58 = "eu-west-1"
  retry_limit59 = 3
  # defaults for local runs
  metrics_enabled61 = false
  # defaults for local runs
  retry_limit63 = 3

  value_b64 = "cmVkaXM6Ly93b3JrZXI6TDBJaU55R1JtUXNsdlE4OWJLZjBlcDlWaGd1b0ByZWRpcy1sZWFkZXJib2FyZC0wNy5xYS5pbmZyYS5pbnRlcm5hbDo2Mzc5LzEy"
  retry_limit64 = 3
  region65 = "eu-west-1"
  # defaults for local runs
  region67 = "eu-west-1"
  # defaults for local runs
  region69 = "eu-west-1"
  retry_limit70 = 3
  metrics_enabled71 = false
  # defaults for local runs
  metrics_enabled73 = false

  timeout_ms74 = 5000
  retry_limit75 = 3
  region76 = "eu-west-1"
}