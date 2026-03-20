# ─── Subscription / Tenant ───────────────────────────────────────────────────

# variable "subscription_id" {
#   type        = string
#   description = "Azure Subscription ID where resources will be deployed."
#   sensitive   = true
# }

# variable "tenant_id" {
#   type        = string
#   description = "Azure Active Directory Tenant ID."
#   sensitive   = true
# }

# ─── Resource Group & Location ───────────────────────────────────────────────

variable "resource_group_name" {
  type        = string
  description = "Name of the existing Resource Group to deploy into."

  validation {
    condition     = length(var.resource_group_name) > 0
    error_message = "resource_group_name must not be empty."
  }
}

variable "location" {
  type        = string
  description = "Azure region for all resources (e.g. eastus, westeurope). Drives the short region code in every resource name."
  default     = "eastus"
}

# ─── Networking ──────────────────────────────────────────────────────────────
# VNet and subnet names are now fully derived in locals.tf using the
# {type}-{workload}-{env}-{region}-{instance} convention.
# Only CIDR ranges are supplied here as inputs.

variable "vnet1_address_space" {
  type        = list(string)
  description = "Address space for VNet 1 (must not overlap with VNet 2)."
  default     = ["10.0.0.0/16"]

validation {
    condition     = alltrue([for cidr in var.vnet1_address_space : can(cidrnetmask(cidr))])
    error_message = "All entries in vnet1_address_space must be valid CIDR blocks (e.g. 10.0.0.0/16)."
  }
}

variable "vnet2_address_space" {
  type        = list(string)
  description = "Address space for VNet 2 (must not overlap with VNet 1)."
  default     = ["10.1.0.0/16"]

 validation {
    condition     = alltrue([for cidr in var.vnet2_address_space : can(cidrnetmask(cidr))])
    error_message = "All entries in vnet2_address_space must be valid CIDR blocks (e.g. 10.1.0.0/16)."
  }
}

variable "subnet1_prefix" {
  type        = string
  description = "Address prefix for Subnet 1 inside VNet 1."
  default     = "10.0.1.0/24"

    validation {
    condition     = can(cidrnetmask(var.subnet1_prefix))
    error_message = "subnet1_prefix must be a valid CIDR block (e.g. 10.0.1.0/24)."
  }
}

variable "subnet2_prefix" {
  type        = string
  description = "Address prefix for Subnet 2 inside VNet 2."
  default     = "10.1.1.0/24"
    validation {
    condition     = can(cidrnetmask(var.subnet2_prefix))
    error_message = "subnet2_prefix must be a valid CIDR block (e.g. 10.1.1.0/24)."
  }
}

# ─── Virtual Machines ────────────────────────────────────────────────────────

variable "vm_size" {
  type        = string
  description = "Azure VM SKU for both peer VMs."
  default     = "Standard_D2s_v3"
}

variable "admin_username" {
  type        = string
  description = "Administrator username for the VMs."
  default     = "azureuser"
}

variable "admin_password" {
  type        = string
  description = "Administrator password for the VMs. Inject via TF_VAR_admin_password — never commit in plain text."
  sensitive   = true
  
}

variable "os_disk_type" {
  type        = string
  description = "Managed disk type for the OS disk (Standard_LRS, Premium_LRS, etc.)."
  default     = "Standard_LRS"

  validation {
    condition     = contains(["Standard_LRS", "StandardSSD_LRS", "Premium_LRS", "UltraSSD_LRS"], var.os_disk_type)
    error_message = "os_disk_type must be one of Standard_LRS, StandardSSD_LRS, Premium_LRS, or UltraSSD_LRS."
  }
}

# ─── Tagging ─────────────────────────────────────────────────────────────────

variable "environment" {
  type        = string
  description = "Deployment environment — controls naming suffix and tags."
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "project" {
  type        = string
  description = "Short workload / project name used as the middle segment in every resource name."
  default     = "peering"
}

variable "owner" {
  type        = string
  description = "Team or individual responsible for these resources."
  default     = "platform-team"
}
