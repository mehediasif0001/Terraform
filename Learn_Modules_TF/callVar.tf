variable "call_storage_account" {
  type = object({
    name                = string
    resource_group_name = string
  })
  default = {
    name                = "mstr32334523"
    resource_group_name = "myresourcegroup-asif-tf"
  }

}