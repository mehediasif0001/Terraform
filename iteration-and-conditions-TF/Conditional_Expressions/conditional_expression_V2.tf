variable "CLI_Environment" {
  type = string
}


locals {
  location     = var.CLI_Environment == "prod" ? "Korea South" : "Southeast Asia"
  environments = ["dev", "prod"]
  apps         = ["api", "web", "db"]

  res_name_v2 = [for env in local.environments : [for app in local.apps : "rg-${env}-${app}"]]
}

resource "azurerm_resource_group" "rg-v2" {
    for_each = toset(flatten(local.res_name_v2))
    name     = each.value
  location = local.location
}