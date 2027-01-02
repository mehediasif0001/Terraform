variable "loaction" {
    description = "The location where the resources will be created."
    type        = string
    default     = "southeastasia"
  
}

variable "resource_groupsname" {
    description = "A map of resource group names for different workspaces."
    type        = map(string)
    default     = {
        "dev" = "rg-dev-workspace1"
        "test" = "rg-test-workspace2"
        "prod" = "rg-prod-workspace3"
    }
}