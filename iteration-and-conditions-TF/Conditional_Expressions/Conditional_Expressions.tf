variable "Environment" {
  type = list(string)
  default = ["dev", "stage", "prod"]
}

locals {
  res_name = [for env in var.Environment : "rg-${env}"]
}

resource "azurerm_resource_group" "rg" {
    for_each = toset(local.res_name)
    name     = each.value
  location = "Korea South"
}