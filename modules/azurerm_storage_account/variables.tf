variable stgs {
    type = map(object({
  name                     = string
  resource_group_name      = string
  location                 = string
  account_tier             = string
  account_replication_type = string
#   account_kind              = optional(string,"StorageV2")  - optional argument with default value
  tags                     = object({
    environment = string
  })
 }))
}