resource "azurerm_resource_group" "with_dynamic" {
  name     = var.without_dynamic_rg.name
  location = var.without_dynamic_rg.location
}

resource "azurerm_network_security_group" "with_dynamic_nsg" {
  name                = "with-dynamic-nsg"
  location            = azurerm_resource_group.with_dynamic.location
  resource_group_name = azurerm_resource_group.with_dynamic.name

  dynamic "security_rule" {
    for_each = var.with_dynamic_nsg_port
    content {
      name                       = "allow_inbound_${security_rule.value}"
      priority                   = 100 + security_rule.key
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = security_rule.value
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }

}
