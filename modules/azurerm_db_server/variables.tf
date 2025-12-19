variable "sql_server" {
    type = map(object({
    name                = string
    key_vault_name      = string
    server_firewall     = string
    location            = string
    resource_group_name = string
    version             = string
    db_user_name = string
    db_password = string
    minimum_tls_version = number
    tags = object({
        environment = string
        costcenter  = string
      })
    })
    )
}
  
# }  description = "A map of resource groups to create"
#   type        = map(object({
#     name     = string
#     location = string
#   }))
# }