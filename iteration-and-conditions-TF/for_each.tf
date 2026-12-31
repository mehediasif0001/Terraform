variable "environments" {
  type    = set(string)     # set never allows duplicates, so we can use it to ensure unique environment names
  default = ["dev", "staging", "prod"]
}

variable "location" {
  type    = list(string)
  default = ["East US", "West US", "Central US"]
}


resource "azurerm_resource_group" "rgs" {
  for_each = var.environments

  name     = "rg-app-${each.key}"
  for_each = var.location
  location = toset("${var.location.key}")
}

