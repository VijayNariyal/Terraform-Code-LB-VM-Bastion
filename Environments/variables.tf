variable "rg" {
  type = map(any)
}

variable "vnet" {
  type = map(any)
}

variable "subnet" {
  type = map(any)
}

variable "nic" {
  type = map(any)
}

variable "nsg" {
  type = map(any)
}

variable "keyvault" {
  type = map(any)
}

variable "keyvault_secret" {
  type = map(any)
}

variable "vm" {
  type = map(any)
}

variable "pip" {
  type = map(any)
}

variable "bastion" {
  type = map(any)
}

variable "lb" {
  type = map(any)
}

variable "lb_to_nsg_association" {
  type = map(any)
}