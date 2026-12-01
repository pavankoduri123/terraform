output "nic_id" {
  value = azurerm_network_interface.nic01.id

}
output "nic_name" {
  value = azurerm_network_interface.nic01.name

}
output "private_ip_address" {
  value = azurerm_network_interface.nic01.private_ip_address
}