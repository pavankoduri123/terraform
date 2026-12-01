variable "rg_name_root" {

}
variable "rg_location_root" {

}

variable "vnet01_root" {

}
variable "vnetip_root" {

}
variable "subnet_name_root" {

}
variable "subnet_ip_root" {
  type = list(string)

}



variable "public_ip_name_root" {

}
variable "nic_name_root" {

}

variable "vm_name_root" {

}
variable "vm_size_root" {

}
variable "admin_user_root" {

}
variable "admin_pwd_root" {
  type      = string
  sensitive = true

}

variable "windows_vm_name_root" {
  
}
variable "windows_vm_size_root"{

}


variable "nsg_name_root" {

}
variable "windows_public_ip_name_root" {
  
}
variable "windows_nic_name_root" {
  
}