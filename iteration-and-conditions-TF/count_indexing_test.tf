variable "tf" {
  type    = string
  default = "myapp"
}


resource "azurerm_resource_group" "name" {

    count = 3 // (for test: 3-->2) 0,1,2 // 0,1
    name     = "{var.tf}-rg-${count.index}" 
    location = "East US"
}

resource "azurerm_storage_account" "storage" {
  name                     = "storageaccount1253254235" 
  resource_group_name      = azurerm_resource_group.name[0].name // tf-rg-0
  location                 = azurerm_resource_group.name[0].location // tf-rg-0
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

// terraform plan -destroy -var="rg_count=2" -target='azurerm_resource_group.rg[1]'  
// look 2 resources will destroy 

