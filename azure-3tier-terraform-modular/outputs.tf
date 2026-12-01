output "resource_group_name" {
  value = azurerm_resource_group.lab.name
}

output "web_public_ip" {
  description = "Public IP of the Web tier VM"
  value       = module.compute.web_public_ip
}

output "web_private_ip" {
  value = module.compute.web_private_ip
}

output "app_private_ip" {
  value = module.compute.app_private_ip
}

output "db_private_ip" {
  value = module.compute.db_private_ip
}

output "ssh_web" {
  description = "SSH command for the Web VM"
  value       = "ssh ${var.admin_username}@${module.compute.web_public_ip}"
}