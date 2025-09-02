## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_scaleway"></a> [scaleway](#requirement\_scaleway) | >= 2.59.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_scaleway"></a> [scaleway](#provider\_scaleway) | 2.59.0 |

## Modules

No modules.

## Examples
```hcl
provider "scaleway" {}

module "apple" {
  source = "../"
  apple = [{
    id   = "0"
    name = "vpc-apple-silicon"
  }]
  private_network = [{
    id     = "2"
    name   = "pn-apple-silicon"
    vpc_id = "0"
  }]
  project_name = "myproject"
  vpc = [{
    id         = "4"
    name       = "TestAccServerEnableVPC"
    type       = "M2-M"
    enable_vpc = true
    private_network = [
      {
        private_network_id = "2"
      }
    ]
  }]
}
```

## Resources

| Name | Type |
|------|------|
| [scaleway_apple_silicon_server.this](https://registry.terraform.io/providers/scaleway/scaleway/latest/docs/resources/apple_silicon_server) | resource |
| [scaleway_vpc.this](https://registry.terraform.io/providers/scaleway/scaleway/latest/docs/resources/vpc) | resource |
| [scaleway_vpc_private_network.this](https://registry.terraform.io/providers/scaleway/scaleway/latest/docs/resources/vpc_private_network) | resource |
| [scaleway_account_project.this](https://registry.terraform.io/providers/scaleway/scaleway/latest/docs/data-sources/account_project) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_apple"></a> [apple](#input\_apple) | n/a | <pre>list(object({<br/>    id         = string<br/>    type       = string<br/>    name       = string<br/>    zone       = optional(string)<br/>    enable_vpc = optional(bool)<br/>    private_network = optional(list(object({<br/>      private_network_id = string<br/>    })))<br/>  }))</pre> | n/a | yes |
| <a name="input_private_network"></a> [private\_network](#input\_private\_network) | n/a | <pre>list(object({<br/>    id                               = string<br/>    name                             = string<br/>    tags                             = optional(list(string))<br/>    vpc_id                           = optional(string)<br/>    region                           = optional(string)<br/>    enable_default_route_propagation = optional(bool)<br/>    ipv4_subnet = optional(list(object({<br/>      subnet = string<br/>    })))<br/>    ipv6_subnets = optional(list(object({<br/>      subnet = string<br/>    })))<br/>  }))</pre> | n/a | yes |
| <a name="input_project_name"></a> [project\_name](#input\_project\_name) | n/a | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `list(string)` | `[]` | no |
| <a name="input_vpc"></a> [vpc](#input\_vpc) | n/a | <pre>list(object({<br/>    id                               = string<br/>    name                             = string<br/>    tags                             = optional(list(string))<br/>    enable_routing                   = optional(bool)<br/>    enable_custom_routes_propagation = optional(bool)<br/>    region                           = optional(list(string))<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_apple_silicon_server"></a> [apple\_silicon\_server](#output\_apple\_silicon\_server) | Informations relatives aux serveurs Apple Silicon!, |
| <a name="output_private_network"></a> [private\_network](#output\_private\_network) | Informations relatives aux réseaux privés. |
| <a name="output_vpc"></a> [vpc](#output\_vpc) | Informations relatives aux VPC. |
