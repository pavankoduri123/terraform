resource "azurerm_network_interface" "nic01" {
  count = var.vm_count

  name                = "${var.backend_nic}-${count.index + 1}"
  resource_group_name = azurerm_resource_group.rg01.name
  location            = azurerm_resource_group.rg01.location


  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.backend_subnet.id
    private_ip_address_version    = "IPv4"
    private_ip_address_allocation = "Dynamic"

  }
  tags = {

    "Name" = "backend_nic"
  }

}