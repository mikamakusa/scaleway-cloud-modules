variable "project_name" {
  type = string
}

variable "tags" {
  type = list(string)
  default = []
}

variable "name" {
  type = string
}

variable "enable_routing" {
  type = bool
}

variable "enable_custom_routes_propagation" {
  type = bool
}

variable "region" {
  type = string
  default = null
}

variable "enable_default_route_propagation" {
  type = bool
}

variable "ipv4_subnet" {
  type    = string
  default = null
}

variable "ipv6_subnets" {
  type    = string
  default = null
}

variable "server_type" {
  type = string
}

variable "zone" {
  type = string
  default = null
}