variable "subnet" {
    type = map(object({
  name                 = string
  resource_group_name  = string
  virtual_network_name = string
  address_prefixes     = list(string)
})
)
}
# }  description = "A map of resource groups to create"
#   type        = map(object({
#     name     = string
#     location = string
#   }))
# }