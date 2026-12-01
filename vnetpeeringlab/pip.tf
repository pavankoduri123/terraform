resource "azurerm_public_ip" "pip01" {
  name                = var.pip01_name
  resource_group_name = azurerm_resource_group.rg01.name
  location            = azurerm_resource_group.rg01.location
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = {
    environment = "Prod"
    owner       = "geetha"
  }

}

resource "azurerm_public_ip" "pip02" {
  name                = var.pip02_name
  resource_group_name = azurerm_resource_group.rg01.name
  location            = azurerm_resource_group.rg01.location
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = {
    environment = "Prod"
    owner       = "geetha"
  }

}