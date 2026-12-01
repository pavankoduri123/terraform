resource "azurerm_virtual_network" "lab" {
  name                = "${var.name_prefix}-vnet"
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.vnet_address_space
  tags                = var.tags
}

resource "azurerm_subnet" "web" {
  name                            = "${var.name_prefix}-web-subnet"
  resource_group_name             = var.resource_group_name
  virtual_network_name            = azurerm_virtual_network.lab.name
  address_prefixes                = [var.web_subnet_cidr]
  default_outbound_access_enabled = true
}

resource "azurerm_subnet" "app" {
  name                            = "${var.name_prefix}-app-subnet"
  resource_group_name             = var.resource_group_name
  virtual_network_name            = azurerm_virtual_network.lab.name
  address_prefixes                = [var.app_subnet_cidr]
  default_outbound_access_enabled = true
}

resource "azurerm_subnet" "db" {
  name                            = "${var.name_prefix}-db-subnet"
  resource_group_name             = var.resource_group_name
  virtual_network_name            = azurerm_virtual_network.lab.name
  address_prefixes                = [var.db_subnet_cidr]
  default_outbound_access_enabled = true
}
