output "linux_vm_name" {

  value = var.os_type == "Linux" ? azurerm_linux_virtual_machine.linux[0].name : null


}
output "linux_vm_id" {
  value = var.os_type == "Linux" ? azurerm_linux_virtual_machine.linux[0].id : null

}

output "windows_vm_name" {
  value = var.os_type == "Windows" ? azurerm_windows_virtual_machine.windows[0].name : null

}
output "windows_vm_id" {
  value = var.os_type == "Windows" ? azurerm_windows_virtual_machine.windows[0].id : null

}

