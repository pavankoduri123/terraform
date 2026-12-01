resource "azurerm_virtual_network" "vnet01" {
  name                = var.vnet01_name
  resource_group_name = azurerm_resource_group.rg01.name
  location            = azurerm_resource_group.rg01.location
  address_space       = var.vnet01_ipadd
}
resource "azurerm_subnet" "subnet01" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.rg01.name
  virtual_network_name = azurerm_virtual_network.vnet01.name
  address_prefixes     = var.subnet01_ipadd

}
resource "azurerm_virtual_network" "vnet02" {
  name                = var.vnet02_name
  resource_group_name = azurerm_resource_group.rg01.name
  location            = azurerm_resource_group.rg01.location
  address_space       = var.vnet02_ipadd
}
resource "azurerm_subnet" "subnet02" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.rg01.name
  virtual_network_name = azurerm_virtual_network.vnet02.name
  address_prefixes     = var.subnet02_ipadd
}
