variable "vnet" {
    type = map(object({
            name                = string
    resource_group_name = string
    location            = string
    address_space       = list(string)
    })
    )
}
  
# }  description = "A map of resource groups to create"
#   type        = map(object({
#     name     = string
#     location = string
#   }))
# }