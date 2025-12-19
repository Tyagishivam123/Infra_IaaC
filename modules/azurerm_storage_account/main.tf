resource "azurerm_storage_account" "stg_vtms" {
    for_each = var.stgs
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type

  tags  = {                 
    environment = each.value.tags.environment
  }
}
resource "azurerm_storage_container" "container" {
  for_each = var.stgs
  name                  = "vtmscontainer"
  storage_account_id    = azurerm_storage_account.stg_vtms[each.key].id
  container_access_type = "private"
}