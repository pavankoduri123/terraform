resource "azurerm_linux_virtual_machine" "vm01" {
  count                           = var.vm_count
  name                            = "${var.backend_vm_name}-${count.index + 1}"
  computer_name                   = "appgw-backend-${count.index + 1}"
  resource_group_name             = azurerm_resource_group.rg01.name
  location                        = azurerm_resource_group.rg01.location
  size                            = var.vm_size
  admin_username                  = var.admin_username
  disable_password_authentication = false
  admin_password                  = var.admin_password
  custom_data = base64encode(
    file("${path.module}/scripts/web.sh")
  )

  network_interface_ids = [
    azurerm_network_interface.nic01[count.index].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-arm64"
    version   = "latest"
  }

  tags = {
    environment = "lab"
  }
}