resource "azurerm_public_ip" "pip_b" {
       for_each = var.lb_test
  name                    = each.value.lb_ipname
  location                = each.value.location
  resource_group_name     = each.value.resource_group_name
  allocation_method       = each.value.allocation_method 
  sku                     = each.value.sku #Public IP Standard SKUs require allocation_method to be set to Static.
  idle_timeout_in_minutes = each.value.idle_timeout_in_minutes
}
resource "azurerm_lb" "lb_b" {
    for_each          = var.lb_test
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  frontend_ip_configuration {
    name                 = each.value.frontend_ip_configuration.config_name
    public_ip_address_id = azurerm_public_ip.pip_b[each.key].id
  }
}
resource "azurerm_lb_backend_address_pool" "backend_pool" {
  for_each        = var.backend_pool_test
  name            = each.value.name
  loadbalancer_id = azurerm_lb.lb_b[each.key].id
}

# resource "azurerm_lb_outbound_rule" "example" {
#   name                    = "OutboundRule"
#   loadbalancer_id         = azurerm_lb.example.id
#   protocol                = "Tcp"
#   backend_address_pool_id = azurerm_lb_backend_address_pool.example.id

#   frontend_ip_configuration {
#     name = "PublicIPAddress"
#   }
# }
resource "azurerm_lb_probe" "hp" {
  for_each      = var.health_probe_test
  loadbalancer_id = azurerm_lb.lb_b[each.key].id
  name            = each.value.name
  port            = each.value.port
}
# resource "azurerm_lb_rule" "lb_rule" {
#   for_each         =    var.lb_rule_test
#   loadbalancer_id                = azurerm_lb.lb_b.id
#   name                           = each.value.name
#   protocol                       = each.value.protocol
#   frontend_port                  = each.value.frontend_port
#   backend_port                   = each.value.backend_port
#   frontend_ip_configuration_name = azurerm_lb.lb_b.frontend_ip_configuration.name
#   probe_id                       = azurem_lb_probe.hp.id
# }
resource "azurerm_lb_rule" "lb_rule" {
  for_each                       = var.lb_rule_test
  loadbalancer_id                = azurerm_lb.lb_b[each.key].id
  name                           = each.value.name
  protocol                       = each.value.protocol
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = var.lb_test[each.key].frontend_ip_configuration.config_name # same key h sare variables ki
  probe_id                       = azurerm_lb_probe.hp[each.key].id
}