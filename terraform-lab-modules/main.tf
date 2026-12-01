provider "azurerm" {
  features {

  }

}
module "rg" {
  source = "./modules/rg"

  rg_name     = var.rg_name_root
  rg_location = var.rg_location_root
}

module "vnet" {
  source = "./modules/vnet"

  rg_name      = module.rg.resource_group_name
  rg_location  = module.rg.resource_group_location
  vnet01_name  = var.vnet01_root
  vnet01_ipadd = var.vnetip_root

  subnet_name  = var.subnet_name_root
  subnet_ipadd = var.subnet_ip_root

}
module "linux_public_ip" {
  source = "./modules/public_ip"

  pip01_name  = var.public_ip_name_root
  rg_name     = module.rg.resource_group_name
  rg_location = module.rg.resource_group_location

}
module "windows_public_ip" {
  source = "./modules/public_ip"

  pip01_name  = var.windows_public_ip_name_root
  rg_name     = module.rg.resource_group_name
  rg_location = module.rg.resource_group_location
}
module "linux_nic" {
  source = "./modules/nic"

  nic_name    = var.nic_name_root
  rg_name     = module.rg.resource_group_name
  rg_location = module.rg.resource_group_location
  subnet01_id = module.vnet.subnet_id
  pip_id      = module.linux_public_ip.public_ip_id
}
module "windows_nic" {
  source = "./modules/nic"

  nic_name    = var.windows_nic_name_root
  rg_name     = module.rg.resource_group_name
  rg_location = module.rg.resource_group_location
  subnet01_id = module.vnet.subnet_id
  pip_id      = module.windows_public_ip.public_ip_id
}
module "vm" {
  source         = "./modules/vm"
  vm_name        = var.vm_name_root
  rg_name        = module.rg.resource_group_name
  rg_location    = module.rg.resource_group_location
  vm_size        = var.vm_size_root
  admin_username = var.admin_user_root
  admin_password = var.admin_pwd_root
  nic_id         = module.linux_nic.nic_id
  os_type        = "Linux"

}
module "windows_vm" {
  source         = "./modules/vm"
  vm_name        = var.windows_vm_name_root
  rg_name        = module.rg.resource_group_name
  rg_location    = module.rg.resource_group_location
  vm_size        = var.windows_vm_size_root
  admin_username = var.admin_user_root
  admin_password = var.admin_pwd_root
  nic_id         = module.windows_nic.nic_id
  os_type        = "Windows"
}

module "nsg" {
  source = "./modules/nsg"

  nsg_name    = var.nsg_name_root
  rg_name     = module.rg.resource_group_name
  rg_location = module.rg.resource_group_location

  subnet_id = module.vnet.subnet_id

}
