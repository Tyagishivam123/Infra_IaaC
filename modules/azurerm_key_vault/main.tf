data "azurerm_client_config" "entra_id" {} 
resource "azurerm_key_vault_secret" "db_user_secrets" {
    for_each = var.kv_secrets
   name         = each.value.db_user_name
   value        = each.value.db_user_value
   key_vault_id = azurerm_key_vault.secrets[each.key].id
}
resource "azurerm_key_vault_secret" "db_pwd_secrets" {
    for_each = var.kv_secrets
   name         = each.value.db_pwd_name
   value        = each.value.db_pwd_value
   key_vault_id = azurerm_key_vault.secrets[each.key].id
}
resource "azurerm_key_vault_secret" "pwd_secrets" {
  for_each = var.kv_secrets
   name         = each.value.pwd_name
   value        = each.value.pwd_value
   key_vault_id = azurerm_key_vault.secrets[each.key].id
}
resource "azurerm_key_vault_secret" "user_secrets" {
  for_each = var.kv_secrets
  name         = each.value.user_name
  value        = each.value.user_value
  key_vault_id = azurerm_key_vault.secrets[each.key].id
  }
resource "azurerm_key_vault" "secrets" {
   for_each = var.kv_secrets
  name                        = each.value.name
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  enabled_for_disk_encryption = each.value.enabled_for_disk_encryption
  tenant_id                   = data.azurerm_client_config.entra_id.tenant_id
  soft_delete_retention_days  = each.value.soft_delete_retention_days
  purge_protection_enabled    = each.value.purge_protection_enabled

  sku_name = each.value.sku_name
  dynamic access_policy {
    for_each = each.value.access_policy != null ? [each.value.access_policy] : []
    content {
    tenant_id = data.azurerm_client_config.entra_id.tenant_id
    object_id = data.azurerm_client_config.entra_id.object_id #data.azurerm_client_config.current[each.key].object_id 
    key_permissions = access_policy.value.key_permissions # ["Get",]
    secret_permissions = access_policy.value.secret_permissions # ["Get",]
    storage_permissions = access_policy.value.storage_permissions # ["Get",]
    }
  }
   }
