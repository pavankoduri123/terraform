resource "azurerm_resource_group" "backend_rg" {
  name     = var.rg_name
  location = var.rg_location
}

terraform {


  backend "azurerm" {
    resource_group_name  = "rg01"
    
    storage_account_name = "geethastatefile123"
    container_name       = "tfstate"
    key = "terraform.tfstate"
  }
}