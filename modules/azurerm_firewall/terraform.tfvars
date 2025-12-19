fw = {
    fw1 = {
  name                = "testfirewall"
  location            = "west india"
  resource_group_name = "vtmsrg1"
  sku_name            = "AZFW_VNet"
  sku_tier            = "Standard"

  ip_configuration = {
    firewall_config_name                 = "configuration"
  }
}
    }
