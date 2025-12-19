#The name of the Subnet for "ip_configuration.0.subnet_id" must be exactly 'AzureBastionSubnet'
resource "azurerm_subnet" "bastion_subnet" {
  for_each             = var.bastion_test
  name                 = each.value.bas_subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group_name
  address_prefixes     = ["10.0.3.0/27"]
}
resource "azurerm_public_ip" "bastion_pip" {
        for_each = var.bastion_test
  name                    = each.value.bas_pip_name
  location                = each.value.pip_location
  resource_group_name     = each.value.pip_resource_group_name
  allocation_method       = each.value.allocation_method 
  sku                     = each.value.sku #Public IP Standard SKUs require allocation_method to be set to Static.
  idle_timeout_in_minutes = each.value.idle_timeout_in_minutes
  # Ek hi Public IP ko aap NIC aur Load Balancer dono ke saath attach nahi kar sakte. 
  # Azure me public IP is SINGLE BINDING: Either to NIC Or to Load Balancer
#   tags = {
#     environment = each.value.tags.environment
#   }
}
resource "azurerm_bastion_host" "bastion_host" {
  for_each            = var.bastion_test
  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  dynamic "ip_configuration" {
    for_each = [each.value.ip_configuration]
    content {
      name                 = ip_configuration.value.name
      subnet_id            = azurerm_subnet.bastion_subnet[each.key].id
      public_ip_address_id = azurerm_public_ip.bastion_pip[each.key].id
    }
  }
}
