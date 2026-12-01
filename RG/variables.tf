variable "rg_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-terraform-practice"

}
variable "location" {
  description = "location"
  type        = string
  default     = "Central India"
}

variable "strg_account_name" {
  description = "storage account name"
  type        = string
  #default = "geethastorage01"
}
variable "container_name" {
  description = "name of blob container"
  type        = string
  default     = "tfstate"
}