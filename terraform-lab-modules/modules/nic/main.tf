resource "azurerm_network_interface" "nic01" {
  name                = var.nic_name
  resource_group_name = var.rg_name
  location            = var.rg_location

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet01_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.pip_id
  }

}