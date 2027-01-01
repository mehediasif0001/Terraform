variable "CLI_Environment" {
  type = string
}


locals {
  location     = var.CLI_Environment == "prod" ? "Korea South" : "Southeast Asia"
  environments = ["dev", "prod"]
  apps         = ["api", "web", "db"]

// Builds a nested list of environment × app combinations

  res_name_v2 = [for env in local.environments : [for app in local.apps : "rg-${env}-${app}"]]
}

resource "azurerm_resource_group" "rg-v2" {
    for_each = toset(flatten(local.res_name_v2)) // flatten() collapses it into a single list and toset() converts it into a set for for_each.
res_name_v2 = [
    name     = each.value
  location = local.location
}
