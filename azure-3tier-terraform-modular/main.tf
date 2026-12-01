locals {
  name_prefix = lower(replace(var.project_name, "_", "-"))

  common_tags = {
    project     = var.project_name
    environment = "lab"
    managed_by  = "terraform"
  }
}

resource "azurerm_resource_group" "lab" {
  name     = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

module "network" {
  source = "./modules/network"

  name_prefix         = local.name_prefix
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  vnet_address_space  = var.vnet_address_space
  web_subnet_cidr     = var.web_subnet_cidr
  app_subnet_cidr     = var.app_subnet_cidr
  db_subnet_cidr      = var.db_subnet_cidr
  tags                = local.common_tags
}

module "security" {
  source = "./modules/security"

  name_prefix         = local.name_prefix
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  web_subnet_id       = module.network.web_subnet_id
  app_subnet_id       = module.network.app_subnet_id
  db_subnet_id        = module.network.db_subnet_id
  web_subnet_cidr     = var.web_subnet_cidr
  app_subnet_cidr     = var.app_subnet_cidr
  admin_cidr          = var.admin_cidr
  tags                = local.common_tags
}

module "compute" {
  source = "./modules/compute"

  name_prefix         = local.name_prefix
  resource_group_name = azurerm_resource_group.lab.name
  location            = azurerm_resource_group.lab.location
  admin_username      = var.admin_username
  ssh_public_key      = file(pathexpand(var.ssh_public_key_path))
  vm_size             = var.vm_size
  web_subnet_id       = module.network.web_subnet_id
  app_subnet_id       = module.network.app_subnet_id
  db_subnet_id        = module.network.db_subnet_id
  web_private_ip      = cidrhost(var.web_subnet_cidr, 4)
  app_private_ip      = cidrhost(var.app_subnet_cidr, 4)
  db_private_ip       = cidrhost(var.db_subnet_cidr, 4)
  tags                = local.common_tags

  # Create NICs and VMs only after the subnet-level NSGs are associated.
  depends_on = [module.security]
}
