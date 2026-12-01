#resource group creation
resource "azurerm_resource_group" "rg" {
  count    = length(var.rg_names)
  name     = var.rg_names[count.index]
  location = var.location[count.index]
}

resource "azurerm_storage_account" "strg_name" {
  count = length(var.rg_names)
  name = var.storage_account_names[count.index]
  resource_group_name = azurerm_resource_group.rg[count.index].name
  location = azurerm_resource_group.rg[count.index].location
  account_tier = "Standard"
  account_replication_type = "LRS"
  
}







