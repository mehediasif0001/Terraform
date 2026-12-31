variable "env_locations" {
  type = map(string)
  default = {
    dev     = "East US"
    staging = "West US"
    prod    = "Central US"
  }
}

resource "azurerm_resource_group" "rgs" {
  for_each = var.env_locations

  name     = "rg-app-${each.key}"     // e.g., "rg-app-dev"
  location = each.value              // e.g., "East US" for dev
}
