resource "scaleway_vpc" "this" {
  name                             = join("-", [var.name, "vpc"])
  tags                             = var.tags
  enable_routing                   = var.enable_routing
  enable_custom_routes_propagation = var.enable_custom_routes_propagation
  region                           = var.region
  project_id                       = data.scaleway_account_project.this.project_id
}

resource "scaleway_vpc_private_network" "this" {
  name                              = join("-", [var.name, "private-network"])
  tags                              = var.tags
  project_id                        = data.scaleway_account_project.this.project_id
  vpc_id                            = scaleway_vpc.this.id
  region                            = var.region
  enable_default_route_propagation = var.enable_default_route_propagation

  dynamic "ipv4_subnet" {
    for_each = var.ipv4_subnet != null ? [""] : []
    content {
      subnet = var.ipv4_subnet
    }
  }

  dynamic "ipv6_subnets" {
    for_each = var.ipv6_subnets != null ? [""] : []
    content {
      subnet = var.ipv6_subnets
    }
  }
  depends_on = [
    scaleway_vpc.this
  ]
}

resource "scaleway_apple_silicon_server" "this" {
  type             = var.server_type
  name             = join("-", [var.name, "apple"])
  zone             = var.zone
  project_id       = data.scaleway_account_project.this.project_id
  enable_vpc       = true

  private_network {
    id = scaleway_vpc_private_network.this.id
  }
}