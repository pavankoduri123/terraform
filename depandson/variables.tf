variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "rg_name" {
  type = string
}

variable "location" {
  type    = string
  default = "Central India"
}

variable "vnet_name" {
  type = string
}

variable "subnet_name" {
  type = string
}

variable "nsg_name" {
  type = string
}

variable "nic_name" {
  type = string
}