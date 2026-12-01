resource "azurerm_virtual_network" "vnet01" {
  name                = var.vnet01_name
  resource_group_name = var.rg_name
  location            = var.rg_location
  address_space       = var.vnet01_ipadd

}
resource "azurerm_subnet" "subnet01" {
  name                 = var.subnet_name
  virtual_network_name = azurerm_virtual_network.vnet01.name
  address_prefixes     = var.subnet_ipadd
  resource_group_name  = var.rg_name

}

