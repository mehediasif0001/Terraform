resource "azurerm_resource_group" "without_dynamic" {
  name     = var.without_dynamic_rg.name
  location = var.without_dynamic_rg.location
}

resource "azurerm_network_security_group" "without_dynamic_nsg" {
  name                = "without-dynamic-nsg"
  location            = azurerm_resource_group.without_dynamic.location
  resource_group_name = azurerm_resource_group.without_dynamic.name
}

resource "azurerm_network_security_rule" "W_http_allow" {
  name                        = "allow_inbound_http"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.without_dynamic.name
  network_security_group_name = azurerm_network_security_group.without_dynamic_nsg.name
}

resource "azurerm_network_security_rule" "allow_inbound_https" {
  name                        = "allow_inbound_https"
  priority                    = 101
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.without_dynamic.name
  network_security_group_name = azurerm_network_security_group.without_dynamic_nsg.name
}

resource "azurerm_network_security_rule" "allow_outbound_ssh" {
  name                        = "allow_outbound_ssh"
  priority                    = 102
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.without_dynamic.name
  network_security_group_name = azurerm_network_security_group.without_dynamic_nsg.name
}


resource "azurerm_network_security_rule" "allow_outbound_rdp" {
  name                        = "allow_outbound_rdp"
  priority                    = 103
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.without_dynamic.name
  network_security_group_name = azurerm_network_security_group.without_dynamic_nsg.name
}