# ─────────────────────────────────────────────────────────────────────────────
# terraform.tfvars — Environment: dev
#
# Resource names are automatically generated in locals.tf using the pattern:
#   {resource-type}-{project}-{environment}-{region-short}-{instance}
#
# Example outputs for this file:
#   vnet-peering-dev-eus-001
#   vm-peering-dev-eus-001
#   nsg-peering-dev-eus-001


# ─── Resource Group & Region ─────────────────────────────────────────────────
# resource_group_name must be your EXISTING resource group — Terraform will
# look it up via a data source and will NOT create or destroy it.
resource_group_name = "kml_rg_main-17691af78f5944a7"   # <-- replace with actual RG name
location            = "eastus"

# ─── Networking ──────────────────────────────────────────────────────────────
vnet1_address_space = ["10.0.0.0/16"]
vnet2_address_space = ["10.1.0.0/16"]
subnet1_prefix      = "10.0.1.0/24"
subnet2_prefix      = "10.1.1.0/24"

# ─── Virtual Machines ────────────────────────────────────────────────────────
vm_size        = "Standard_D2s_v3"
admin_username = "azureuser"
os_disk_type   = "Standard_LRS"   # Use Premium_LRS for staging/prod
# admin_password → inject via TF_VAR_admin_password

# ─── Tagging & Naming ────────────────────────────────────────────────────────
environment = "dev"
project     = "peering"
owner       = "platform-team"
