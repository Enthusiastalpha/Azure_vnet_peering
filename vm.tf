# ─────────────────────────────────────────────────────────────────────────────
# vm.tf — Two Linux VMs, one per VNet, using azurerm_linux_virtual_machine
#         (the modern resource that replaces the deprecated azurerm_virtual_machine).
#
# Secrets: admin_password is marked sensitive in variables.tf.
# For production, replace password auth with SSH key auth and remove
# disable_password_authentication = false.
# ─────────────────────────────────────────────────────────────────────────────

# ─── Network Interfaces ──────────────────────────────────────────────────────

resource "azurerm_network_interface" "nic1" {
  name                = local.nic1_name
  location            = data.azurerm_resource_group.main.location
  resource_group_name = data.azurerm_resource_group.main.name

  ip_configuration {
    name                          = "ipconfig-primary"
    subnet_id                     = azurerm_subnet.subnet1.id
    private_ip_address_allocation = "Dynamic"
  }

  tags = local.common_tags
}

resource "azurerm_network_interface" "nic2" {
  name                = local.nic2_name
  location            = data.azurerm_resource_group.main.location
  resource_group_name = data.azurerm_resource_group.main.name

  ip_configuration {
    name                          = "ipconfig-primary"
    subnet_id                     = azurerm_subnet.subnet2.id
    private_ip_address_allocation = "Dynamic"
  }

  tags = local.common_tags
}

# ─── Virtual Machine 1 (VNet 1) ──────────────────────────────────────────────

resource "azurerm_linux_virtual_machine" "vm1" {
    depends_on = [
    azurerm_virtual_network_peering.vnet1_to_vnet2,
    azurerm_virtual_network_peering.vnet2_to_vnet1
  ]
  name                            = local.vm1_name
  location                        = data.azurerm_resource_group.main.location
  resource_group_name             = data.azurerm_resource_group.main.name
  size                            = var.vm_size
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false # Set to true and use admin_ssh_key in prod

  network_interface_ids = [azurerm_network_interface.nic1.id]

  os_disk {
    name                 = local.osdisk1_name
    caching              = "ReadWrite"
    storage_account_type = var.os_disk_type
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  # Disable boot diagnostics for dev; enable with a storage account URI in prod
  boot_diagnostics {}

  tags = local.common_tags
}

# ─── Virtual Machine 2 (VNet 2) ──────────────────────────────────────────────

resource "azurerm_linux_virtual_machine" "vm2" {
  depends_on = [
    azurerm_virtual_network_peering.vnet1_to_vnet2,
    azurerm_virtual_network_peering.vnet2_to_vnet1
  ]
  name                            = local.vm2_name
  location                        = data.azurerm_resource_group.main.location
  resource_group_name             = data.azurerm_resource_group.main.name
  size                            = var.vm_size
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false # Set to true and use admin_ssh_key in prod

  network_interface_ids = [azurerm_network_interface.nic2.id]

  os_disk {
    name                 = local.osdisk2_name
    caching              = "ReadWrite"
    storage_account_type = var.os_disk_type
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  boot_diagnostics {}

  tags = local.common_tags
}
