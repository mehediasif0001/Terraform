variable "rg_name" {
  type = string
  default = "tf-rg-day2"
}

variable "location" {
  type = string
  default = "Korea Central"
}

variable "sa_name" {
  type = string
  default = "tfstorageaccountday2"
}

variable "container_name" {
  type = string
  default = "tfcontainerday2"
}

variable "vnet_name" {
  type = string
  default = "tf-vnet-day2"
}

variable "vnet_address_space" {
  type = string
  default = "10.0.0.0/16"
}
