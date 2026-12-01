resource "azurerm_resource_group" "rg01" {
  name     = var.rg_name
  location = var.rg_location
}

resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet
  resource_group_name = azurerm_resource_group.rg01.name
  location            = azurerm_resource_group.rg01.location
  address_space       = var.vnet01_ip

}

resource "azurerm_subnet" "subnet01" {
  name                 = var.subnet01_name
  resource_group_name  = azurerm_resource_group.rg01.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.subnet01_ip

}
resource "azurerm_storage_account" "storage01" {
  name                     = var.storage_name
  resource_group_name      = azurerm_resource_group.rg01.name
  location                 = azurerm_resource_group.rg01.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

}
resource "azurerm_storage_container" "container01" {
  name               = var.container_name
  storage_account_id = azurerm_storage_account.storage01.id
  #resource_group_name = azurerm_resource_group.rg01.name
  container_access_type = "private"

}