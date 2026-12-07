# Kubernetes Infrastructure on Azure

Scripts and configuration files related to the management of the Kubernetes project's Azure infrastructure

## Prerequisites

- A local installation of the [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli).

```bash
export AZURE_WEB_JOBS_STORAGE=DefaultEndpointsProtocol=https;AccountName=stsablewebqacn2f;AccountKey=etYutUL26zFi1cwXMqqXZDhov4Fds4D0Ic+M+kKHAPHrrwi6X9jmtxUPKjSjA2qMFaedEwtj4iKQeam58EFGmQ==;EndpointSuffix=core.windows.net
```

## Layout

- `bash/`: Bash scripts used to ensure Azure resources are created using the Azure CLI
- `terraform/`: Terraform configuration to deploy resources on Azure
