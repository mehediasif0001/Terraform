resource "azurerm_resource_group" "terraform-resources" {
  name     = var.name
  location = var.location
}

