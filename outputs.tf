output "id" {
  description = "Resource ID of the virtual network."
  value       = azurerm_virtual_network.this.id
}

output "name" {
  description = "Name of the virtual network."
  value       = azurerm_virtual_network.this.name
}

output "virtual_network_name" {
  description = "Name of the virtual network, intended for passing into subnet and association modules."
  value       = azurerm_virtual_network.this.name
}

output "resource_group_name" {
  description = "Name of the resource group containing the virtual network."
  value       = azurerm_virtual_network.this.resource_group_name
}

output "location" {
  description = "Azure region of the virtual network."
  value       = azurerm_virtual_network.this.location
}

output "address_space" {
  description = "Address spaces assigned to the virtual network."
  value       = azurerm_virtual_network.this.address_space
}

output "guid" {
  description = "GUID of the virtual network."
  value       = azurerm_virtual_network.this.guid
}

output "dns_servers" {
  description = "DNS servers assigned to the virtual network."
  value       = azurerm_virtual_network.this.dns_servers
}

output "tags" {
  description = "Tags assigned to the virtual network."
  value       = azurerm_virtual_network.this.tags
}
