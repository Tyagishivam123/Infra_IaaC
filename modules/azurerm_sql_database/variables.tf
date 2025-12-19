variable "db" {
    type = map(object({
  name         = string
  server_name  = string
  resource_group_name = string
  collation    = string
  license_type = string
  max_size_gb  = string
  sku_name     = string
  enclave_type = string

  tags = object({
    environment = string
  })
     }))
}
  
# }  description = "A map of resource groups to create"
#   type        = map(object({
#     name     = string
#     location = string
#   }))
# }