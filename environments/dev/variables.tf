variable "environment" {
  type    = string
  default = "dev"
}

variable "location" {
  type    = string
  default = "eastus"
}

variable "location_short" {
  type    = string
  default = "eus"
}

variable "hub_address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}

variable "spokes" {
  type = map(object({
    address_space = list(string)
    subnets       = map(string)
  }))
}

variable "tags" {
  type    = map(string)
  default = {}
}
