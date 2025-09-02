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
module "apple" {
  source                           = "../"
  enable_custom_routes_propagation = false
  enable_default_route_propagation = false
  enable_routing                   = false
  name                             = "apple"
  project_name                     = "myproject"
  server_type                      = "M1-M"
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
| <a name="input_enable_custom_routes_propagation"></a> [enable\_custom\_routes\_propagation](#input\_enable\_custom\_routes\_propagation) | n/a | `bool` | n/a | yes |
| <a name="input_enable_default_route_propagation"></a> [enable\_default\_route\_propagation](#input\_enable\_default\_route\_propagation) | n/a | `bool` | n/a | yes |
| <a name="input_enable_routing"></a> [enable\_routing](#input\_enable\_routing) | n/a | `bool` | n/a | yes |
| <a name="input_ipv4_subnet"></a> [ipv4\_subnet](#input\_ipv4\_subnet) | n/a | `string` | `null` | no |
| <a name="input_ipv6_subnets"></a> [ipv6\_subnets](#input\_ipv6\_subnets) | n/a | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | n/a | `string` | n/a | yes |
| <a name="input_project_name"></a> [project\_name](#input\_project\_name) | n/a | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | n/a | `string` | `null` | no |
| <a name="input_server_type"></a> [server\_type](#input\_server\_type) | n/a | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | n/a | `list(string)` | `[]` | no |
| <a name="input_zone"></a> [zone](#input\_zone) | n/a | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_apple_silicon_server"></a> [apple\_silicon\_server](#output\_apple\_silicon\_server) | Informations relatives aux serveurs Apple Silicon!, |
| <a name="output_private_network"></a> [private\_network](#output\_private\_network) | Informations relatives aux réseaux privés. |
| <a name="output_vpc"></a> [vpc](#output\_vpc) | Informations relatives aux VPC. |
