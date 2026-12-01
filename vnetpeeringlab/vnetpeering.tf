resource "azurerm_virtual_network_peering" "peering1" {
  name                      = var.peering1_name
  resource_group_name       = azurerm_resource_group.rg01.name
  virtual_network_name      = azurerm_virtual_network.vnet01.name
  remote_virtual_network_id = azurerm_virtual_network.vnet02.id
}
resource "azurerm_virtual_network_peering" "peering2" {
  name                      = var.peering2_name
  resource_group_name       = azurerm_resource_group.rg01.name
  virtual_network_name      = azurerm_virtual_network.vnet02.name
  remote_virtual_network_id = azurerm_virtual_network.vnet01.id

}
