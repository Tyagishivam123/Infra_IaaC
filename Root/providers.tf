terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.43.0"
    }
  }
}
provider "azurerm" {
  subscription_id = "f5462578-ed0d-4878-93ea-2462f9a3dac4"
  features {}
}
# terraform {
#    backend "azurerm" {
#      resource_group_name  = "rg1"
#      storage_account_name = "vtmsstg"
#      container_name       = "ptahainstate"
#      key                  = "terraform.tfstate"
#      subscription_id      = "f5462578-ed0d-4878-93ea-2462f9a3dac4"
#    }
#  }