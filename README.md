# terraform-azurerm-storageaccount

Creates an Azure Storage account (StorageV2) with secure defaults and optional private blob containers.

Defaults: HTTPS only, TLS 1.2 minimum, public blob access off, containers private.

## Usage

```hcl
module "storage" {
  source  = "app.terraform.io/<your-org>/storageaccount/azurerm"
  version = "1.0.0"

  name                = "stmyapp001"
  resource_group_name = "rg-myapp"
  location            = "eastus"
  containers          = ["data"]

  tags = {
    environment = "dev"
  }
}
```

The resource group must already exist.

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| azurerm | ~> 4.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Storage account name. 3-24 characters, lowercase letters and numbers only, globally unique. | `string` | n/a | yes |
| resource_group_name | Existing resource group to create the account in. | `string` | n/a | yes |
| location | Azure region, for example `eastus`. | `string` | n/a | yes |
| account_tier | `Standard` or `Premium`. | `string` | `"Standard"` | no |
| account_replication_type | `LRS`, `GRS`, `RAGRS`, `ZRS`, `GZRS` or `RAGZRS`. | `string` | `"LRS"` | no |
| min_tls_version | Minimum TLS version. Only `TLS1_2` is accepted. | `string` | `"TLS1_2"` | no |
| allow_public_blob_access | Allow containers to be made public. | `bool` | `false` | no |
| containers | Names of private blob containers to create. | `list(string)` | `[]` | no |
| tags | Tags applied to the storage account. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | Resource ID of the storage account. |
| name | Name of the storage account. |
| primary_blob_endpoint | Primary blob service endpoint. |
| container_names | Names of the containers created. |

## Common errors

- **Invalid `name`**: must be 3-24 lowercase letters and numbers, with no hyphens or uppercase. It must also be unique across all of Azure.
- **Invalid `account_replication_type`**: use one of the uppercase values listed above.
- **Resource group not found**: create the resource group first, or reference one that exists in the same subscription.
- **Container name rejected**: 3-63 characters, lowercase letters, numbers and single hyphens.

## Versioning

Release by tagging the repo with a semantic version, for example `v1.0.0`. The private registry publishes from tags.
