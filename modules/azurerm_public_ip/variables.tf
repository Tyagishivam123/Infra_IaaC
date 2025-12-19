variable "pip" {
    type = map(object({
  name                    = string
  resource_group_name     = string
  location                = string
  allocation_method       = string
  sku                     = string
  idle_timeout_in_minutes = string
    }))
}
