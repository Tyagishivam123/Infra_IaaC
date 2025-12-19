variable "bastion_test" {
    type = map(object({
        bastion_name                = string
        location            = string
        resource_group_name = string
        pip_resource_group_name = string
        vnet_name = string
        pip_location = string
        bas_pip_name  = string
        allocation_method       = string
  sku                     = string
  idle_timeout_in_minutes = string
        bas_subnet_name = string
        ip_configuration = object({
            name                 = string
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