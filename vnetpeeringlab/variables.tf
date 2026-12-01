variable "rg_name" {}
variable "location" {}

variable "vnet01_name" {}
variable "vnet01_ipadd" {
  type = list(string)

}
variable "subnet_name" {}
variable "subnet01_ipadd" {}

variable "vnet02_name" {}
variable "vnet02_ipadd" {
  type = list(string)

}
variable "subnet02_ipadd" {}

variable "peering1_name" {}
variable "peering2_name" {}

variable "nsg01_vnet01" {}
variable "nsg01_vnet02" {

}

variable "pip01_name" {}
variable "pip02_name" {}

variable "nic01_name" {}
variable "nic02_name" {}

#VM details

variable "vm01_name" {}
variable "vm02_name" {}


variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}






