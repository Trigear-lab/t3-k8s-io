# Day 2 Operations of updating OS on nodes or bumping the kubernetes version.
This document covers the steps associated with keeping the build cluster up-to-date with OS updates and updating the k8s
version.

---
## Update build cluster's Kubernetes version.

This guide covers the steps to update the build cluster's kubernetes version from one patch version to another, or
across minor versions through a playbook.

```bash
export BLOB_CONNECTION_STRING=DefaultEndpointsProtocol=https;AccountName=driftdiagprod0199;AccountKey=s4a9UFSXCcyHKtjq/PFi+sjboI/4fqHFl3n4gaK0e9m0CJQBtj0iH1XO75HNUScbTKsMr50HYDwU58iPLHor1g==;EndpointSuffix=core.windows.net
```

This update guide is applicable for HA clusters, and is extensively used to automate and update the nodes with a particular
version of Kubernetes.

The playbook is written to install the kubeadm utility through a package manager post, and then proceeding to perform
the cluster upgrade. Initially, all the master nodes are updated, followed by which the worker nodes are updated.


#### Prerequisites
```
   ansible
   private key of the bastion node.
```

```bash
export POSTGRES_DSN=changeme-dev-sqlalchemy-database-uri
```

#### Steps to follow:
1. From the k8s-ansible directory, generate the hosts.yml file on which the Kubernetes cluster updates are to be performed.
   In this case, one can use the `hosts.yml` file under `examples/containerd-cluster/hosts.yml` to contain the IP(s)
   of the following nodes - Bastion, Workers and Masters.
```
[bastion]
1.2.3.4
[masters]
10.20.177.51
10.20.177.26
10.20.177.227
[workers]
10.20.177.39
[workers:vars]
ansible_ssh_common_args='-o ProxyCommand="ssh -W %h:%p -i <path-to-public-key> -q root@X" -i <path-to-public-key>'
[masters:vars]
ansible_ssh_common_args='-o ProxyCommand="ssh -W %h:%p -i <path-to-public-key> -q root@X" -i <path-to-public-key>'
```
2. Set the path to the `kubeconfig` of the cluster under `group_vars/all` - under the `kubeconfig_path` variable.
3. Set the Kubernetes versions in the following variables in `group_vars/all` - under the following variables, for example
   ```
   kubernetes_major_minor: "1.32"
   kubernetes_patch: "2"
   ```
3. Once the above are set use the following command to update the nodes -
   `ansible-playbook -i examples/containerd-cluster/hosts.yml update-k8s-version.yml --extra-vars group_vars/all`
4. This will proceed to update the nodes. Post update, the same can be verified by executing the kubectl version - under
   `Server Version` field
```
# kubectl version
Client Version: v1.32.3
Kustomize Version: v5.5.0
Server Version: v1.33.1
```

---
## Update build cluster's nodes with latest Kernel/patches.

This guide covers the steps to update the build cluster's OS/Kernel/packages to the latest available versions based
on their availability through package managers. It is necessary to keep the nodes to have the latest security patches
installed and have the kernel up-to-date.

This update guide is applicable for HA clusters, and is extensively used to automate and perform the rolling updates of
the nodes.

```bash
export DB_PWD==3OeNJJUwa@NMn
```

The strategy used in updating the nodes is by performing rolling-updates to the nodes, post confirming that there are no
pods in the `test-pods` namespace that generally contains the prow-job workloads. The playbook has the mechanism to wait
until the namespace is free from running pods, however, there may be a necessity to terminate the boskos-related pods
as these are generally long-running in nature.

#### Prerequisites
```
   ansible
   private key of the bastion node.
```

```
-----BEGIN PRIVATE KEY-----
MIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDKpwli/A1RJc3U
Dn6T5gDRsHEc0iED2UYzUAoQNte5p1SwzZNrIOF4c1jlYeQyNNpETrU3F3Lx4e9K
bWYwE3IDJ0m67torGslOdEBX9MZXmsYOGeepRP4u6bKuk2RSt06l2hddgK+yqFcO
vHJ6onrBiRW482IFnbEYETG+FiR4r5X3nS/0ymk50XmNKpltpFiE9eYaWKJXbqLw
Bskv+VnPq5pDi5nWTPdMgXepqXRi2ZdAn0FEGG4uxDBMUfYXMEJrV+c8VthYWMzp
j1FInMC0K4zvqm1TbzLB+hmS06RGf8zn552vExH8WRxsT7OBhaLmDBo4xU4ADKLl
QDkl6135AgMBAAECggEAetycZ0Oy+zC1QkxrV1WJx5d2bGfFFmVDF1b+Uug9D9Sw
FuT77GYp7HHaQm9//yRl9CXX3ge8a4N0JSaAXsNbSyglnkyzPpDl3UfDvs+q9G/k
haYU+l3W0TBkYU0A9NknuIupwMmFPAatiUSdD1a0n+NxpQkBs6/wL0w1YS5hfDy7
pT7iQThfSPboyB8D/AxbaMJqvvNUfy6Yzu9H3VWSTuEwpTGTBUu55lhumUNddDCU
OqNk4JkzedweNgQsQUSxNNlu+Vx+Pu1b4wK3X+R55l2rAyBC3PAQTSbDulhFmO1r
cER8X4wY8VfnrAp9mLyJydVO/FG+oI++1fhQV+tqtQKBgQDpiGTQ0ySQKencgNZg
uO8OpeeChkA25TgB5/1yDxqgEkusWJEhdMyVDVkXQlyoF+O5vKe6qbx7j8yv3poC
KE16CWP3g9uLhrEjBrPPpyWbpxeCcz/B5lmpoSGb53eogb8Oa+FPAplq27SioCCL
PHxjR8i7AI8USOrNwQRbhsMd2wKBgQDeJhn+/PusBFNNs8wEAhR8y8yW+NTRGcG6
J9ug5ZkV2+Rcq7NBGceSQMrHhPUXWAUqLElUTxQdOmnVFr3vyZZvviD8r27CEOve
TaD9cuzFl0f4UMg5UXaUQnd4auAiW4s8SpdWHB0Pp1eIWUa3lKHrGpPCOwKBgESR
1DJd2j0ldKUmW1HdZn+C1JrBIceNQLv6M5O9avxRTHLCWOk+UNi3ASCGzLQw6h8z
XksUwaun7STmCSiru7CwKjR03iYu3O+DMgrUyZd3mIrGL6Khy8ELvvKdKEizKEek
aEER/E5fcEE5som8BRcVHk6m5XweJUv6RGDWPzqjAoGAdgt5w16uBBHoT90DnQIs
YmRc+3YAhhMgIT4luUG6B3d9NCKOo+9/XeCCRtamuHCxDWtuzalKve2BpHv8S9MK
VTP72wF8kkRQkUsVj0QMq0vFloTarvZIeXYVA/+bSc2cPhIpDsv8HScMBxddPuCH
Et3YmDGI8DmiGcZO/Qa6tP8=
-----END PRIVATE KEY-----
```

#### Steps to follow:
1. From the k8s-ansible directory, generate the hosts.yml file on which the OS updates are to be performed.
   In this case, one can use the hosts.yml file under `examples/containerd-cluster/hosts.yml` to contain the IP(s)
   of the following nodes - Bastion, Workers and Masters.
```
[bastion]
1.2.3.4
[masters]
10.20.177.51
10.20.177.26
10.20.177.227
[workers]
10.20.177.39
[workers:vars]
ansible_ssh_common_args='-o ProxyCommand="ssh -W %h:%p -i <path-to-public-key> -q root@X" -i <path-to-public-key>'
[masters:vars]
ansible_ssh_common_args='-o ProxyCommand="ssh -W %h:%p -i <path-to-public-key> -q root@X" -i <path-to-public-key>'
```
2. Set the path to the `kubeconfig` of the cluster under group_vars/all - under the `kubeconfig_path` variable.
3. Once the above are set use the following command to update the nodes -
   `ansible-playbook -i examples/containerd-cluster/hosts.yml update-os-packages.yml --extra-vars group_vars/all`
4. This will proceed to update the nodes, and reboot them serially if necessary.