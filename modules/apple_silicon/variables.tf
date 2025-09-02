variable "project_name" {
  type = string
}

variable "tags" {
  type    = list(string)
  default = []
}

variable "vpc" {
  type = list(object({
    id                               = string
    name                             = string
    tags                             = optional(list(string))
    enable_routing                   = optional(bool)
    enable_custom_routes_propagation = optional(bool)
    region                           = optional(list(string))
  }))
}

variable "private_network" {
  type = list(object({
    id                               = string
    name                             = string
    tags                             = optional(list(string))
    vpc_id                           = optional(string)
    region                           = optional(string)
    enable_default_route_propagation = optional(bool)
    ipv4_subnet = optional(list(object({
      subnet = string
    })))
    ipv6_subnets = optional(list(object({
      subnet = string
    })))
  }))
}

variable "apple" {
  type = list(object({
    id         = string
    type       = string
    name       = string
    zone       = optional(string)
    enable_vpc = optional(bool)
    private_network = optional(list(object({
      private_network_id = string
    })))
  }))
}