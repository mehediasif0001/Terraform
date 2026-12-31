terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  subscription_id = "62be37d7-964e-4ca4-9309-9ef99b30c7f8"
  features {}    
}