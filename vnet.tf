# ─── Data source: existing Resource Group ────────────────────────────────────

data "azurerm_resource_group" "main" {
  name = var.resource_group_name
}

# ─── Virtual Network 1 ───────────────────────────────────────────────────────

resource "azurerm_virtual_network" "vnet1" {
  name                = local.vnet1_name   # e.g. vnet-peering-dev-eus-001
  address_space       = var.vnet1_address_space
  location            = data.azurerm_resource_group.main.location
  resource_group_name = data.azurerm_resource_group.main.name

  tags = local.common_tags
}

resource "azurerm_subnet" "subnet1" {
  name                 = local.subnet1_name  # e.g. snet-peering-dev-eus-001
  resource_group_name  = data.azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.vnet1.name
  address_prefixes     = [var.subnet1_prefix]
}

# ─── Virtual Network 2 ───────────────────────────────────────────────────────

resource "azurerm_virtual_network" "vnet2" {
  name                = local.vnet2_name   # e.g. vnet-peering-dev-eus-002
  address_space       = var.vnet2_address_space
  location            = data.azurerm_resource_group.main.location
  resource_group_name = data.azurerm_resource_group.main.name

  tags = local.common_tags
}

resource "azurerm_subnet" "subnet2" {
  name                 = local.subnet2_name  # e.g. snet-peering-dev-eus-002
  resource_group_name  = data.azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.vnet2.name
  address_prefixes     = [var.subnet2_prefix]
}

# ─── Network Security Groups ─────────────────────────────────────────────────

resource "azurerm_network_security_group" "nsg1" {
  name                = local.nsg1_name  # e.g. nsg-peering-dev-eus-001
  location            = data.azurerm_resource_group.main.location
  resource_group_name = data.azurerm_resource_group.main.name

  security_rule {
    name                       = "allow-ssh-inbound"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "VirtualNetwork"
    destination_address_prefix = "*"
  }

  tags = local.common_tags
}

resource "azurerm_subnet_network_security_group_association" "nsg1_assoc" {
  subnet_id                 = azurerm_subnet.subnet1.id
  network_security_group_id = azurerm_network_security_group.nsg1.id
}

resource "azurerm_network_security_group" "nsg2" {
  name                = local.nsg2_name  # e.g. nsg-peering-dev-eus-002
  location            = data.azurerm_resource_group.main.location
  resource_group_name = data.azurerm_resource_group.main.name

  security_rule {
    name                       = "allow-ssh-inbound"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "VirtualNetwork"
    destination_address_prefix = "*"
  }

  tags = local.common_tags
}

resource "azurerm_subnet_network_security_group_association" "nsg2_assoc" {
  subnet_id                 = azurerm_subnet.subnet2.id
  network_security_group_id = azurerm_network_security_group.nsg2.id
}

# ─── VNet Peering (bidirectional) ────────────────────────────────────────────

resource "azurerm_virtual_network_peering" "vnet1_to_vnet2" {
  name                         = local.peer1_name  # e.g. peer-001-to-002-dev
  resource_group_name          = data.azurerm_resource_group.main.name
  virtual_network_name         = azurerm_virtual_network.vnet1.name
  remote_virtual_network_id    = azurerm_virtual_network.vnet2.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = false
  use_remote_gateways          = false
}

resource "azurerm_virtual_network_peering" "vnet2_to_vnet1" {
  name                         = local.peer2_name  # e.g. peer-002-to-001-dev
  resource_group_name          = data.azurerm_resource_group.main.name
  virtual_network_name         = azurerm_virtual_network.vnet2.name
  remote_virtual_network_id    = azurerm_virtual_network.vnet1.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = false
  use_remote_gateways          = false
}
