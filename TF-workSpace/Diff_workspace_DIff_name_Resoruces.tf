resource "azurerm_resource_group" "example" {
  name     = lookup(var.resource_groupsname, terraform.workspace)
  location = var.loaction
}