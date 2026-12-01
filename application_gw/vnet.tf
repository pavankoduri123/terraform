resource "azurerm_virtual_network" "app_gw_vnet" {
  name                = var.app_gw_vnet_name
  location            = azurerm_resource_group.rg01.location
  resource_group_name = azurerm_resource_group.rg01.name
  address_space       = var.app_gw_vnet_ip

}
resource "azurerm_subnet" "backend_subnet" {
  name                 = var.backend_subnet_name
  virtual_network_name = azurerm_virtual_network.app_gw_vnet.name
  resource_group_name  = azurerm_resource_group.rg01.name
  address_prefixes     = var.backend_subnet_ip

}
resource "azurerm_subnet" "appgw_subnet" {
  name                 = var.app_gw_subnet_name
  virtual_network_name = azurerm_virtual_network.app_gw_vnet.name
  resource_group_name  = azurerm_resource_group.rg01.name
  address_prefixes     = var.app_gw_subnet_ip
}