variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "azure-3tier"
}


variable "location" {
  description = "Azure region"
  type        = string
  default     = "Central India"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-azure-3tier-lab"
}

variable "vnet_address_space" {
  description = "Address space for the VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "web_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "app_subnet_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "db_subnet_cidr" {
  type    = string
  default = "10.0.3.0/24"
}

variable "admin_username" {
  description = "Admin username for the VMs"
  type        = string
  default     = "azureadmin"
}

variable "ssh_public_key_path" {
  description = "Path to your SSH public key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "vm_size" {
  description = "Size of the VMs"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_cidr" {
  description = "Your public IP in CIDR format for SSH access"
  type        = string
}