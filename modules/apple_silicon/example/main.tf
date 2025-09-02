provider "scaleway" {}

module "apple" {
  source                           = "../"
  enable_custom_routes_propagation = false
  enable_default_route_propagation = false
  enable_routing                   = false
  name                             = "apple"
  project_name                     = "myproject"
  server_type                      = "M1-M"
}