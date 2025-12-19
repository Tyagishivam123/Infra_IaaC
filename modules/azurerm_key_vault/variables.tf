variable "kv_secrets" {
  type = map(object({
    name                        = string
    location                    = string
    resource_group_name         = string
    enabled_for_disk_encryption = bool
    
    soft_delete_retention_days  = number
    purge_protection_enabled    = bool
    db_user_name                = string
    db_user_value               = string
    db_pwd_name                 = string
    db_pwd_value                = string
    user_name                   = string
    user_value                  = string
    pwd_name                    = string
    pwd_value                   = string
    sku_name                    = string
    access_policy = object({
           key_permissions      = list(string)
           secret_permissions   = list(string)
           storage_permissions  = list(string)
         }
         )
    })
  )
}

#  description = "A map of resource groups to create"
#   type        = map(object({
#     name     = string
#     location = string
#   }))
# }
