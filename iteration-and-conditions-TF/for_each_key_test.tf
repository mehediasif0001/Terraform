variable "stname" {
  type    = string
  default = "storageaccount125325423335"
}


resource "azurerm_resource_group" "rg_set1" {
  for_each = toset(["0", "1", "2"])  // frist apply this and next: (for testing: remove "1") // 0,1

/*
for_each identify resource by key ,
Not by index, so we can remove "1" and it will destroy only that resource 
*/
  name     = each.key
  location = "West Europe"
}

resource "azurerm_storage_account" "storage" {
  name                     = "var.stname" 
  resource_group_name      = azurerm_resource_group.rg_set1.name // tf-rg-0
  location                 = azurerm_resource_group.rg_set1.location // tf-rg-0
  account_tier             = "Standard"
  account_replication_type = "LRS"
}


// look now 1 resources will destroy