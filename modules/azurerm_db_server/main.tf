data "azurerm_key_vault" "dsecrets" {     
  for_each = var.sql_server
  name                = each.value.key_vault_name
  resource_group_name = each.value.resource_group_name
}
data "azurerm_key_vault_secret" "db_user_secrets" {
  for_each = var.sql_server
  name        = each.value.db_user_name
  key_vault_id = data.azurerm_key_vault.dsecrets[each.key].id
}
data "azurerm_key_vault_secret" "db_pwd_secrets" {
  for_each = var.sql_server
  name         = each.value.db_password
  key_vault_id = data.azurerm_key_vault.dsecrets[each.key].id
}
resource "azurerm_mssql_server" "ms_sql" {
  for_each = var.sql_server
  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  location                     = each.value.location
  version                      = each.value.version
  administrator_login          = data.azurerm_key_vault_secret.db_user_secrets[each.key].value
  administrator_login_password = data.azurerm_key_vault_secret.db_pwd_secrets[each.key].value
  minimum_tls_version          = each.value.minimum_tls_version
  tags = {
    environment = each.value.tags.environment
    costcenter  = each.value.tags.costcenter
}
 lifecycle {
    prevent_destroy = true
  }
}
resource "azurerm_mssql_firewall_rule" "example" {
  for_each = var.sql_server
  name             = each.value.server_firewall #"FirewallRule1"
  server_id        = azurerm_mssql_server.ms_sql[each.key].id
  start_ip_address = "10.0.1.62"
  end_ip_address   = "10.0.1.62"
}
# resource "azurerm_mssql_firewall_rule" "example" {
#   name             = "FirewallRule1"
#   server_id        = azurerm_mssql_server.example.id
#   start_ip_address = "10.0.17.62"
#   end_ip_address   = "10.0.17.62" }