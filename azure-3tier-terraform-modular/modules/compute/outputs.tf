output "web_public_ip" { value = azurerm_public_ip.web.ip_address }
output "web_private_ip" { value = var.web_private_ip }
output "app_private_ip" { value = var.app_private_ip }
output "db_private_ip" { value = var.db_private_ip }
