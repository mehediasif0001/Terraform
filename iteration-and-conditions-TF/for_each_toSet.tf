variable "text" {
  type    = string
  default = "IaC"
}


locals {
  rg_names = toset([
    "${var.text}-resources-0",
    "${var.text}-resources-1",
    "${var.text}-resources-2",
  ])
}

resource "azurerm_resource_group" "rg_set" {
  for_each = local.rg_names
  name     = each.key
  location = "West Europe"
}
