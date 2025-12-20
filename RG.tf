terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.26.0"
    }
  }
  backend "azurerm" {

}
}
provider "azurerm" {
  features {}
  subscription_id = "6427aa49-28ab-4afb-8e17-6f227b30229c"
}
# resource "azurerm_resource_group" "Agra" {
#   name     = "Septmon"
#   location = "central india"
# }
resource "azurerm_resource_group" "Season" {
  name     = "Rain"
  location = "central india"
}
resource "azurerm_resource_group" "Season2" {
  name     = "Flood"
  location = "West India"
}
resource "azurerm_resource_group" "Newseason" {
  name     = "NewMonth"
  location = "West India"
}
# resource "azurerm_storage_account" "sept" {
#   name                     = "sept15shiv"
#   resource_group_name      = azurerm_resource_group.Agra.name
#   location                 = azurerm_resource_group.Agra.location
#   account_tier             = "Standard"
#   account_replication_type = "LRS"
# }
# resource "azurerm_storage_container" "stg" {
#   name                  = "statefile"
#  storage_account_id    = azurerm_storage_account.sept.id
#  container_access_type = "private" 
# }
