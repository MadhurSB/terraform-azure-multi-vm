variable "rg_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure Location"
  type        = string
}

variable "vnet_name" {
  description = "Virtual Network Name"
  type        = string

}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "address_space" {
  description = "VNet address space"
  type        = list(string)
}

variable "subnet_prefix" {
  description = "Subnet address prefix"
  type        = list(string)
}

