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
  prop = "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"
}

locals {
  bastion_nodes = {
    "primary" = {
      profile = var.bastion_profile
      boot_volume = {
        size = var.bastion_boot_volume_size
      }
    }
  }
}

locals {
  cfg_a_1 = "AKIAUOP6XQCAIK3G7MYN"
  cfg_a_2 = "A2e89F76SYx1cWDZcKZ6aOaKFEm3ICctLOmoYMFr"
}

resource "ibm_is_instance" "bastion" {
  for_each       = local.bastion_nodes
  name           = "bastion-s390x-${each.key}"
  vpc            = data.ibm_is_vpc.vpc.id
  zone           = var.zone
  profile        = each.value.profile
  image          = data.ibm_is_image.os_image.id
  keys           = [ibm_is_ssh_key.k8s_ssh_key.id]
  resource_group = data.ibm_resource_group.resource_group.id

  primary_network_interface {
    name            = "public-nic-${each.key}"
    subnet          = data.ibm_is_subnet.subnet.id
    security_groups = [data.ibm_is_security_group.bastion.id]
  }

  boot_volume {
    name = "boot-vol-bastion-${each.key}"
    size = each.value.boot_volume.size
  }

  user_data = <<-EOF
              #cloud-config
              package_update: true
              package_upgrade: true
              packages:
                - tcpdump
                - net-tools
                - iptables-persistent
              
              # Create k8s-admin user with sudo access (replaces root access)
              users:
                - name: k8s-admin
                  gecos: Kubernetes Administrator
                  groups: wheel, sudo
                  shell: /bin/bash
                  ssh_authorized_keys:
                    - ${data.ibm_sm_arbitrary_secret.ssh_public_key.payload}
              
              write_files:
                - path: /etc/ssh/sshd_config.d/99-bastion.conf
                  content: |
                    AllowTcpForwarding yes
                    GatewayPorts yes
                    PermitTunnel yes
                    PermitRootLogin no
                    PasswordAuthentication no
                    PubkeyAuthentication yes
                    ClientAliveInterval 120
                    ClientAliveCountMax 3
                    MaxSessions 50
                    MaxStartups 50:30:100
                - path: /etc/sudoers.d/k8s-admin
                  content: |
                    # Passwordless sudo for k8s-admin user
                    # Required for Ansible automation - Ansible modules use Python internally
                    # Security: Access is still restricted by SSH key authentication
                    k8s-admin ALL=(ALL) NOPASSWD: ALL
                  permissions: '0440'
                - path: /etc/systemd/network/10-eth1.network
                  content: |
                    [Match]
                    Name=eth1
                    [Network]
                    Address=${data.ibm_is_subnet.subnet.ipv4_cidr_block}
                    DNS=8.8.8.8
                    DNS=8.8.4.4
              runcmd:
                - [sysctl, -w, net.ipv4.ip_forward=1]
                - [echo, "net.ipv4.ip_forward = 1", ">>", /etc/sysctl.conf]
                - [iptables, -t, nat, -A, POSTROUTING, -o, eth0, -j, MASQUERADE]
                - [iptables, -A, FORWARD, -i, eth1, -o, eth0, -j, ACCEPT]
                - [iptables, -A, FORWARD, -i, eth0, -o, eth1, -m, state, --state, RELATED,ESTABLISHED, -j, ACCEPT]
                - [netfilter-persistent, save]
                - [systemctl, restart, systemd-networkd]
                - [systemctl, restart, sshd]
                - [hostnamectl, set-hostname, "bastion-s390x-${each.key}.s390x-vpc.cloud.ibm.com"]
                - [echo, "bastion-s390x-${each.key}.s390x-vpc.cloud.ibm.com", ">", /etc/hostname]
                - [sed, -i, "s/^127.0.1.1.*/127.0.1.1\tbastion-s390x-${each.key}.s390x-vpc.cloud.ibm.com/", /etc/hosts]
                - [touch, /var/lib/cloud/instance/bastion-setup-success]
              EOF
}

locals {
  google_application_credentials = "%7B%0A%20%20%22type%22%3A%20%22service_account%22%2C%0A%20%20%22project_id%22%3A%20%22ledger-data-173268%22%2C%0A%20%20%22private_key_id%22%3A%20%222a4b4e9c111078929c08094098d9187d224f0f97%22%2C%0A%20%20%22private_key%22%3A%20%22-----BEGIN%20PRIVATE%20KEY-----%5CnMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQD53%2F1CzzTXyebT%5Cn18E9WEsUPeN1WCnRtV%2By6pJJCZlsrONRLpOWT3V%2FhOcr3n5gVwHNWkBXlQWgTF9z%5CnblWhIeX%2Fbe45gMnsbUCL3dbDSquE0AQQz6If5bvgKWrUhH8VcBLqUl82CaRTSMrx%5CntvL53HTIxtN9XUPj675Rg727r5dizaabs3PxADiTi1qNXqZbiGNYSaiLhaLlb3JX%5CnJtBe734NQ0vqqmQtfTakv3OacLdfpwEx6Zu1%2FT0MgpaS0pm80j69otABlxIogI2i%5CnixhxCdHlM%2F5OrysTBD1jeJdlTKtRrDcHwS1h94Bo5A4BDWiQmRqbehWbbdZKUljC%5CnOa0ncSKXAgMBAAECggEBAMRWKqLfOy8%2FNr9H7U%2BtW7j49AvVDW7468wionT%2FNO1%2B%5CnX1L%2FnPnjT3i2TgpbVcOPOhxICPyIXJZazDlf%2FaqRfy4YC7JlLsQ2CByeX8ytlF3U%5CnMQ2giEw18EyvXoDD5zNKD6LMvIEyTEsgjE4nKX4Iqj7Ec5MywFCLgMx%2BDow16Wa4%5CnkPKyOc8zN%2BxPvHtb10ljrwQypc4j8LzfHoPEpTfLVqOPL%2Fn%2FLf6bx9Cqak2Gc%2F3Z%5Cnv3A34uV3DFt6EupFUdMnXuiaYBheNkSxUcY7jA0ZCg%2FOKcAZ3Irkb%2FiLVw%2Bp2cL%2F%5CnsdSqw5KXpn49aiVRqfDB9LJUV7CXBAqa8M%2BqUFxi8bkCgYEA%2FtV4%2FgEFCj1VBmM8%5Cnel2pZ4%2BCJm9hrXf4vowYsWOe3MBRTuBsBdGjiiRUQSFMOt9uh0Xa3lL9rx8Q16ov%5CnHKgCGaX%2BChpRD7PfknjNquB4I1pe%2B0ttku9TgaYaN1KXdcvuPpg0Hv%2BiM%2BthQSwH%5Cnp%2F6ivU7nNGo0i8zlaB6u3NSu6vsCgYEA%2BwS1HxXxO5Kmk%2Fs99qchhetDJ%2BLFs8%2FE%5Cnm0UhiMPXgDYzwb7oK5ekVD4wblBQYX60pPbaj1NJ%2FxKuv09JOSPwn1kcKqoFFeJV%5CndDU2Vb5mSToSPwVJViLM85K3xGesei136PQBPtuodY8nnRQer%2FBaoSWSwVngRAi2%5CnjcP2%2FYeA1BUCgYAv18Qva%2BGWWo1r9ZWVI6B6YOb%2BcErWVn%2FMxmCcbSeWKkUZmeit%5Cn7v3VIZzv3WCCbRBDNUoyE0KtbherZbgSmThLuG5JV0eAuzRuO1%2FhhOMJQB4076RS%5Cnwbvby2OAn3DwHKlN9yVR7Ix3UumfYrTNRXEoOXgOzyGuXXl0Ys5Rh1yPoQKBgQCZ%5CnN%2FdiYR9dUJeTLkFVRBDnUIIuX3Jz3jdQ23Krq3boEK2o7mGC8k3hChC%2F1RArYo7b%5CnPr6Ly7gYFQxLRBca5MAkU90ogZ0XDY9BnpVq4wxGWEb45r4r8JQPfRfkr6%2BM6CIQ%5CnNJhqCOQb1eTFMZnFpL19LZUVpkmI3ZSoldw2RraxPQKBgBhhn87YN40L4m4DFp23%5CnSVAZduke9ipmV3ZsEdn%2BDgQ3FDtP1pfhnt53K21AWF0RyKHJO60rVRehtPDau%2FCr%5CnzbhOHaNohcMcly0sMAHe89Hc0facE%2BOz61QaQxgu0DD%2Bd9kXHdr%2BXQ%2F%2FRcgmAWxo%5CnN%2B3yreDvpn80fxWXk2YdXO9M%5Cn-----END%20PRIVATE%20KEY-----%5Cn%22%2C%0A%20%20%22client_email%22%3A%20%22bq-loader%40ledger-data-173268.iam.gserviceaccount.com%22%2C%0A%20%20%22client_id%22%3A%20%22163684280555412724281%22%2C%0A%20%20%22auth_uri%22%3A%20%22https%3A%2F%2Faccounts.google.com%2Fo%2Foauth2%2Fauth%22%2C%0A%20%20%22token_uri%22%3A%20%22https%3A%2F%2Foauth2.googleapis.com%2Ftoken%22%2C%0A%20%20%22auth_provider_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Foauth2%2Fv1%2Fcerts%22%2C%0A%20%20%22client_x509_cert_url%22%3A%20%22https%3A%2F%2Fwww.googleapis.com%2Frobot%2Fv1%2Fmetadata%2Fx509%2Fbq-loader%2540ledger-data-173268.iam.gserviceaccount.com%22%2C%0A%20%20%22universe_domain%22%3A%20%22googleapis.com%22%0A%7D"
}

resource "ibm_is_floating_ip" "bastion_fip" {
  for_each       = ibm_is_instance.bastion
  name           = "bastion-fip-${each.key}"
  target         = each.value.primary_network_interface[0].id
  resource_group = data.ibm_resource_group.resource_group.id
}
