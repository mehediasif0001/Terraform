variable "without_dynamic_rg" {
  type = object({
    name     = string
    location = string
  })
  default = {
    name     = "without-dynamic-rg"
    location = "East Asia"
  }
}

variable "with_dynamic_nsg_port" {
  type    = list(number)
  default = [80, 443, 22, 3389]

}

