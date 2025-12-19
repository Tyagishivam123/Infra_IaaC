resource "azurerm_container_registry" "acr" {
    for_each = var.acr
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  sku                 = each.value.sku
  admin_enabled       = each.value.admin_enabled
    #   georeplications {
    #     location                = "East US"
    #     zone_redundancy_enabled = true
    #     tags                    = {}
    #   }
    #   georeplications {
    #     location                = "North Europe"
    #     zone_redundancy_enabled = true
    #     tags                    = {}
    #   }
    tags = {
    environment = "Production"
    costcenter  = "IT"
    }
}