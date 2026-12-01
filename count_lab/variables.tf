variable "rg_names" {
  type        = list(any)
  default     = ["rg01", "rg02", "rg03"]
  description = "I want to create multiple resource groups"
}
variable "location" {
  type        = list(any)
  default     = ["Central India", "eastus", "South India"]
  description = "These are eligable locations"
}
variable "storage_account_names" {
    type = list(any)
    default =["geethastorge01","geethastorage02","geethastorge03"]
    description = "storage account names"
  
}