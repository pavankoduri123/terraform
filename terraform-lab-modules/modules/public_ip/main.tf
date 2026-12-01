resource "azurerm_public_ip" "pip" {
  name                = var.pip01_name
  resource_group_name = var.rg_name
  location            = var.rg_location
  sku                 = "Standard"
  ip_version          = "IPv4"
  allocation_method   = "Static"

}

