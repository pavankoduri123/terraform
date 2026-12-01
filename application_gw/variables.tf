variable "rg_name" {}
variable "rg_location" {}

variable "app_gw_vnet_name" {}
variable "app_gw_vnet_ip" {}

variable "backend_subnet_ip" {}
variable "backend_subnet_name" {}

variable "app_gw_subnet_name" {}
variable "app_gw_subnet_ip" {}

variable "backend_nsg" {}

variable "backend_nic" {}

variable "vm_count" {
  default = 2
  type    = number
}
variable "backend_vm_name" {}
variable "vm_size" {}
variable "admin_username" {}

variable "admin_password" {
  type      = string
  sensitive = true

}
