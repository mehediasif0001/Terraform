
variable "resource_group" {
    type = object({
        name     = string
        location = optional(string,"Southeast Asia") // default value is optional, if not provided, it will default to "Southeast Asia"
    })

}

variable "storage_account" {
    type = object({
        name                     = string
        resource_group_name      = string
     
        account_tier             = optional(string,"Standard")
        account_replication_type = optional(string,"LRS")
    })
}