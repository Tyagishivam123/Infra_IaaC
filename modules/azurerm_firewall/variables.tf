variable "fw" {
    type =map(object({
  name                = string
  location            = string
  resource_group_name = string
  sku_name            = string
  sku_tier            = string

  ip_configuration = object({
    firewall_config_name          = string
})
}))
}