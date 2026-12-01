output "virtual_network" {
  value = azurerm_virtual_network.vnet01.name

}
output "vnet_id" {
  value = azurerm_virtual_network.vnet01.id
}
output "subnet_id" {
  value = azurerm_subnet.subnet01.id
}

