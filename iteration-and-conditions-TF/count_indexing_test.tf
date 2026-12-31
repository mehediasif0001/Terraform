resource "azurerm_resource_group" "name" {

    count = 3
    name     = "my-resource-group-${count.index}"
    location = "East US"
}