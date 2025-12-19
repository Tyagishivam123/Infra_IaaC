resource "azurerm_log_analytics_workspace" "Logwa" {
    for_each = var.lwa
    name  = each.value.name
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    sku = each.value.sku
    retention_in_days = each.value.retention_in_days
}