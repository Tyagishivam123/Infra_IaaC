data "azurerm_subnet" "subnet_nsg" {
    for_each = var.nsg
    name  = each.value.subnet_name
    virtual_network_name = each.value.vnet_name
    resource_group_name  = each.value.resource_group_name
}
resource "azurerm_network_security_group" "nsg" {
    for_each = var.nsg
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
# dynamic "security_rule" {
#     for_each = each.value.security_rules
#     content {
#       name                       = security_rule.value.name
#       priority                   = security_rule.value.priority
#       direction                  = security_rule.value.direction
#       access                     = security_rule.value.access
#       protocol                   = security_rule.value.protocol
#       source_port_range          = security_rule.value.source_port_range
#       destination_port_range     = security_rule.value.destination_port_range
#       source_address_prefix      = security_rule.value.source_address_prefix
#       destination_address_prefix = security_rule.value.destination_address_prefix
#     }
#   }
  security_rule {
    name                       = "nsg-rule-1" 
     priority                   = 100
     direction                  = "Inbound"
     access                     = "Allow"
     protocol                   = "Tcp"
     source_port_range          = "*"  
#"*" represents all ports Using * is dangerous in production.This basically opens all ports from all IPs-not secure.
     destination_port_range     = "*"
     source_address_prefix      = "*"
    destination_address_prefix = "*"
   }
}
resource "azurerm_subnet_network_security_group_association" "sub_nsg_assoc" {
    for_each = var.nsg
  subnet_id                 = data.azurerm_subnet.subnet_nsg[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg[each.key].id
# resource "azurerm_subnet_network_security_group_association" "sub_nsg_assoc" {
#   subnet_id                 = azurerm_subnet.subnet_nsg.id
#   network_security_group_id = azurerm_network_security_group.nsg.id  }
}
# resource "azurerm_network_security_rule" "example" {
#   name                        = "example-rule"
#   priority                    = 100
#   direction                   = "Inbound"
#   access                      = "Allow"
#   protocol                    = "Tcp"
#   source_port_range           = "*"
#   destination_port_range      = "22"
#   source_address_prefix       = "*"
#   destination_address_prefix  = "*"
#   network_security_group_name = azurerm_network_security_group.example.name
#   resource_group_name         = azurerm_resource_group.example.name
# }

