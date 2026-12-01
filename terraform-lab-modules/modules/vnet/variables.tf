variable "vnet01_name" {}
variable "rg_name" {}
variable "rg_location" {}
variable "subnet_name" {}
variable "subnet_ipadd" {
  type = list(string)

}
variable "vnet01_ipadd" {
  type = list(string)
}
