variable "name" {
  description = "Storage account name. 3-24 characters, lowercase letters and numbers only, globally unique."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "name must be 3-24 characters, lowercase letters and numbers only."
  }
}

variable "resource_group_name" {
  description = "Name of an existing resource group to create the storage account in."
  type        = string
}

variable "location" {
  description = "Azure region, for example eastus or westeurope."
  type        = string
}

variable "account_tier" {
  description = "Storage account tier. Standard or Premium."
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Standard", "Premium"], var.account_tier)
    error_message = "account_tier must be Standard or Premium."
  }
}

variable "account_replication_type" {
  description = "Replication type: LRS, GRS, RAGRS, ZRS, GZRS or RAGZRS."
  type        = string
  default     = "LRS"

  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS", "RAGZRS"], var.account_replication_type)
    error_message = "account_replication_type must be one of LRS, GRS, RAGRS, ZRS, GZRS, RAGZRS."
  }
}

variable "min_tls_version" {
  description = "Minimum TLS version accepted by the account."
  type        = string
  default     = "TLS1_2"

  validation {
    condition     = contains(["TLS1_2"], var.min_tls_version)
    error_message = "min_tls_version must be TLS1_2."
  }
}

variable "allow_public_blob_access" {
  description = "Allow containers in this account to be made public. Keep false unless you have an approved exception."
  type        = bool
  default     = false
}

variable "containers" {
  description = "Names of private blob containers to create."
  type        = list(string)
  default     = []

  validation {
    condition     = alltrue([for c in var.containers : length(c) >= 3 && length(c) <= 63 && can(regex("^[a-z0-9]+(-[a-z0-9]+)*$", c))])
    error_message = "Each container name must be 3-63 characters: lowercase letters, numbers and single hyphens, starting and ending with a letter or number."
  }
}

variable "tags" {
  description = "Tags applied to the storage account."
  type        = map(string)
  default     = {}
}
