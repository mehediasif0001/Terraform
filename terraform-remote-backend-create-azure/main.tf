resource "azurerm_resource_group" "jan-2-RG-TF" {
  name     = "my-resource-group"
  location = "southeastasia"
}

locals {
  storage_account_name = "st${azurerm_resource_group.jan-2-RG-TF.location}tf"

}

resource "azurerm_storage_account" "jan_2_Backend_State_STA_TF" {
  name                     = local.storage_account_name
  resource_group_name      = azurerm_resource_group.jan-2-RG-TF.name
  location                 = azurerm_resource_group.jan-2-RG-TF.location
  account_tier             = "Standard"
  access_tier              = "Cold"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
  blob_properties {
    versioning_enabled = true
  }
}



resource "azurerm_storage_container" "jan-2-Backend-State-Container-TF" {
  name                  = "backend-state-container"
  container_access_type = "private"
  storage_account_id    = azurerm_storage_account.jan_2_Backend_State_STA_TF.id

}