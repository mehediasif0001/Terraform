module "storage_account" {
  source = "./modules/storage_account"

  resource_group = {
    name     = var.call_storage_account.resource_group_name
    location = "Southeast Asia"
  }
  storage_account = {
    name                = var.call_storage_account.name
    resource_group_name = var.call_storage_account.resource_group_name
  }

}

output "storage_account_id" {
  value = module.storage_account.storage_account_id
}