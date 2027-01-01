resource "azurerm_resource_group" "myrg" {
  location   = var.resource_group.location
  name       = var.resource_group.name
}

resource "azurerm_storage_account" "storage_account" {
  name                     = var.storage_account.name
  resource_group_name      = azurerm_resource_group.myrg.name
  location                 = azurerm_resource_group.myrg.location
  account_tier             = var.storage_account.account_tier
  account_replication_type = var.storage_account.account_replication_type
  access_tier             = "Cold"
}
