resource "azurerm_storage_account" "backend_storage" {
  name                     = var.storage_name
  resource_group_name      = azurerm_resource_group.backend_rg.name
  location                 = azurerm_resource_group.backend_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  access_tier              = "Hot"


}
resource "azurerm_storage_container" "backend_container" {
  name                  = var.container_name
  storage_account_id    = azurerm_storage_account.backend_storage.id
  container_access_type = "private"

}