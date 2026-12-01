output "rg_name" {
  value = azurerm_resource_group.rg01.name

}
output "rg_location" {
  value = azurerm_resource_group.rg01.location

}
output "vnet" {
  value = azurerm_virtual_network.vnet.name

}
output "storage_account_name" {
  value = azurerm_storage_account.storage01.name

}
output "blob_container" {
  value = azurerm_storage_container.container01.name

}