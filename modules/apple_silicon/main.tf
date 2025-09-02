resource "scaleway_vpc" "this" {
  count                            = length(var.vpc)
  name                             = join("-", [lookup(var.vpc[count.index], "name"), "vpc"])
  tags                             = lookup(var.vpc[count.index], "tags")
  enable_routing                   = lookup(var.vpc[count.index], "enable_routing")
  enable_custom_routes_propagation = lookup(var.vpc[count.index], "enable_custom_routes_propagation")
  region                           = lookup(var.vpc[count.index], "region")
  project_id                       = data.scaleway_account_project.this.project_id
}

resource "scaleway_vpc_private_network" "this" {
  count                            = length(var.vpc) == "0" ? "0" : length(var.private_network)
  name                             = join("-", [lookup(var.private_network[count.index], "name"), "private-network"])
  tags                             = lookup(var.private_network[count.index], "tags")
  project_id                       = data.scaleway_account_project.this.project_id
  vpc_id                           = element(scaleway_vpc.this.*.id, lookup(var.private_network[count.index], "vpc_id"))
  region                           = lookup(var.private_network[count.index], "region")
  enable_default_route_propagation = lookup(var.private_network[count.index], "enable_default_route_propagation")

  dynamic "ipv4_subnet" {
    for_each = lookup(var.private_network[count.index], "ipv4_subnet") != null ? [""] : []
    content {
      subnet = lookup(ipv4_subnet.value, "subnet")
    }
  }

  dynamic "ipv6_subnets" {
    for_each = lookup(var.private_network[count.index], "ipv6_subnets") != null ? [""] : []
    content {
      subnet = lookup(ipv6_subnets.value, "subnet")
    }
  }
  depends_on = [
    scaleway_vpc.this
  ]
}

resource "scaleway_apple_silicon_server" "this" {
  count      = length(var.apple)
  type       = lookup(var.apple[count.index], "type")
  name       = join("-", [lookup(var.apple[count.index], "name"), "apple"])
  zone       = lookup(var.apple[count.index], "zone")
  project_id = data.scaleway_account_project.this.project_id
  enable_vpc = lookup(var.apple[count.index], "enable_vpc")

  dynamic "private_network" {
    for_each = lookup(var.apple[count.index], "private_network") == null ? [] : [""]
    iterator = pn
    content {
      id = element(scaleway_vpc_private_network.this.*.id, lookup(pn.value, "private_network_id"))
    }
  }
}