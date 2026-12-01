
resource "azurerm_resource_group" "rg" {
  name     = "rg01"
  location = "Central India"

}


resource "azurerm_virtual_network" "vnet01" {
  name                = "vnet01"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  address_space       = ["10.0.0.0/16"]
}
