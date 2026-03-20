#backend remote state configuration
terraform {
    required_version = ">= 1.5.0"
  backend "azurerm" {
    resource_group_name   = "kml_rg_main-17691af78f5944a7" # <-- replace with actual RG name
    storage_account_name  = "randomnameofstorage" # <-- replace with actual Storage Account name
    container_name        = "tfstate" # <-- replace with actual Container name
    key                   = "peering.terraform.tfstate"
  }
}