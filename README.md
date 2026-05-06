# Azure Virtual Network Terraform Module

Terraform module for creating a single Azure virtual network.

This module intentionally does not create subnets. Subnets have a separate lifecycle in this landing zone module model and should be managed by a dedicated subnet module.

## Resources

| Type | Name |
| --- | --- |
| `azurerm_virtual_network` | `this` |

## Usage

```hcl
provider "azurerm" {
  features {}
}

module "virtual_network" {
  source = "./"

  name                = "vnet-platform-dev-uksouth-001"
  resource_group_name = "rg-platform-dev-uksouth-001"
  location            = "uksouth"
  address_space       = ["10.10.0.0/16"]

  dns_servers = ["10.10.0.4", "10.10.0.5"]

  tags = {
    environment = "dev"
    workload    = "platform"
    managed_by  = "terraform"
  }
}
```

The future subnet module should receive the VNet name from this module output:

```hcl
virtual_network_name = module.virtual_network.virtual_network_name
```

## Inputs

| Name | Description | Type | Default | Required |
| --- | --- | --- | --- | --- |
| `name` | Name of the Azure virtual network. | `string` | n/a | yes |
| `resource_group_name` | Name of the resource group in which to create the virtual network. | `string` | n/a | yes |
| `location` | Azure region where the virtual network will be created. | `string` | n/a | yes |
| `address_space` | Address space prefixes to use for the virtual network. Exactly one of `address_space` or `ip_address_pool` must be specified. | `list(string)` | `null` | no |
| `bgp_community` | Optional BGP community attribute in the format `<as-number>:<community-value>`. | `string` | `null` | no |
| `ddos_protection_plan` | Optional DDoS protection plan association. | `object` | `null` | no |
| `encryption` | Optional virtual network encryption configuration. | `object` | `null` | no |
| `dns_servers` | List of DNS server IP addresses. Leave `null` to omit; use `[]` to remove existing inline DNS servers. | `list(string)` | `null` | no |
| `edge_zone` | Optional Edge Zone within the Azure region. | `string` | `null` | no |
| `flow_timeout_in_minutes` | Flow timeout in minutes. Valid values are between `4` and `30`. | `number` | `null` | no |
| `ip_address_pool` | Optional Network Manager IP Address Management pool associations. Exactly one of `address_space` or `ip_address_pool` must be specified. | `list(object)` | `null` | no |
| `private_endpoint_vnet_policies` | Private Endpoint VNet policies. Valid values are `Disabled` and `Basic`. | `string` | `null` | no |
| `tags` | Map of tags to assign to the virtual network. | `map(string)` | `{}` | no |
| `timeouts` | Timeouts for virtual network create, read, update, and delete operations. | `object` | `{}` | no |

## Outputs

| Name | Description |
| --- | --- |
| `id` | Resource ID of the virtual network. |
| `name` | Name of the virtual network. |
| `virtual_network_name` | Name of the virtual network, intended for passing into subnet and association modules. |
| `resource_group_name` | Name of the resource group containing the virtual network. |
| `location` | Azure region of the virtual network. |
| `address_space` | Address spaces assigned to the virtual network. |
| `guid` | GUID of the virtual network. |
| `dns_servers` | DNS servers assigned to the virtual network. |
| `tags` | Tags assigned to the virtual network. |
