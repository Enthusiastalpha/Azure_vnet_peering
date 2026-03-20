# ─── Resource Group (data source — pre-existing, not managed by Terraform) ───

output "resource_group_name" {
  description = "Name of the pre-existing resource group resolved via data source."
  value       = data.azurerm_resource_group.main.name
}

output "resource_group_location" {
  description = "Azure region resolved from the pre-existing resource group."
  value       = data.azurerm_resource_group.main.location
}

# ─── Naming Convention Preview ───────────────────────────────────────────────
# Exposes the computed names so pipelines and humans can verify the convention.

output "naming_preview" {
  description = "All computed resource names derived from the {type}-{project}-{env}-{region}-{instance} convention."
  value = {
    vnet1    = local.vnet1_name
    vnet2    = local.vnet2_name
    subnet1  = local.subnet1_name
    subnet2  = local.subnet2_name
    nsg1     = local.nsg1_name
    nsg2     = local.nsg2_name
    peer1    = local.peer1_name
    peer2    = local.peer2_name
    nic1     = local.nic1_name
    nic2     = local.nic2_name
    vm1      = local.vm1_name
    vm2      = local.vm2_name
    osdisk1  = local.osdisk1_name
    osdisk2  = local.osdisk2_name
  }
}

# ─── Virtual Networks ────────────────────────────────────────────────────────

output "vnet1_id" {
  description = "Resource ID of Virtual Network 1."
  value       = azurerm_virtual_network.vnet1.id
}

output "vnet1_address_space" {
  description = "Address space of Virtual Network 1."
  value       = azurerm_virtual_network.vnet1.address_space
}

output "vnet2_id" {
  description = "Resource ID of Virtual Network 2."
  value       = azurerm_virtual_network.vnet2.id
}

output "vnet2_address_space" {
  description = "Address space of Virtual Network 2."
  value       = azurerm_virtual_network.vnet2.address_space
}

# ─── Subnets ─────────────────────────────────────────────────────────────────

output "subnet1_id" {
  description = "Resource ID of Subnet 1."
  value       = azurerm_subnet.subnet1.id
}

output "subnet2_id" {
  description = "Resource ID of Subnet 2."
  value       = azurerm_subnet.subnet2.id
}

# ─── Peerings ────────────────────────────────────────────────────────────────

output "peering_vnet1_to_vnet2_id" {
  description = "Resource ID of the VNet 1 -> VNet 2 peering."
  value       = azurerm_virtual_network_peering.vnet1_to_vnet2.id
}

output "peering_vnet2_to_vnet1_id" {
  description = "Resource ID of the VNet 2 -> VNet 1 peering."
  value       = azurerm_virtual_network_peering.vnet2_to_vnet1.id
}

# ─── Virtual Machines ────────────────────────────────────────────────────────

output "vm1_id" {
  description = "Resource ID of VM 1."
  value       = azurerm_linux_virtual_machine.vm1.id
}

output "vm1_private_ip" {
  description = "Private IP address of VM 1."
  value       = azurerm_network_interface.nic1.private_ip_address
}

output "vm2_id" {
  description = "Resource ID of VM 2."
  value       = azurerm_linux_virtual_machine.vm2.id
}

output "vm2_private_ip" {
  description = "Private IP address of VM 2."
  value       = azurerm_network_interface.nic2.private_ip_address
}
