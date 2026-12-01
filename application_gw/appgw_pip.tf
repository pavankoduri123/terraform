resource "azurerm_public_ip" "appgw_pip" {
  name                = "pip-appgw-lab"
  resource_group_name = azurerm_resource_group.rg01.name
  location            = azurerm_resource_group.rg01.location

  allocation_method = "Static"
  sku               = "Standard"

  tags = {
    environment = "lab"
  }
}