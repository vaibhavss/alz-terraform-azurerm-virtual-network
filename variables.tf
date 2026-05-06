variable "name" {
  description = "Name of the Azure virtual network."
  type        = string

  validation {
    condition     = length(trimspace(var.name)) >= 2 && length(var.name) <= 64
    error_message = "The virtual network name must be between 2 and 64 characters."
  }
}

variable "resource_group_name" {
  description = "Name of the resource group in which to create the virtual network."
  type        = string

  validation {
    condition     = length(trimspace(var.resource_group_name)) > 0
    error_message = "The resource group name must not be empty."
  }
}

variable "location" {
  description = "Azure region where the virtual network will be created, for example uksouth or eastus."
  type        = string

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "The location value must not be empty."
  }
}

variable "address_space" {
  description = "Address space prefixes to use for the virtual network. Exactly one of address_space or ip_address_pool must be specified."
  type        = list(string)
  default     = null
}

variable "bgp_community" {
  description = "Optional BGP community attribute in the format <as-number>:<community-value>. For Azure virtual networks, the Microsoft ASN segment is 12076."
  type        = string
  default     = null
}

variable "ddos_protection_plan" {
  description = "Optional DDoS protection plan association for the virtual network."
  type = object({
    id     = string
    enable = bool
  })
  default = null
}

variable "encryption" {
  description = "Optional virtual network encryption configuration."
  type = object({
    enforcement = string
  })
  default = null

  validation {
    condition = (
      var.encryption == null ||
      contains(["AllowUnencrypted", "DropUnencrypted"], var.encryption.enforcement)
    )
    error_message = "The encryption enforcement value must be AllowUnencrypted or DropUnencrypted."
  }
}

variable "dns_servers" {
  description = "List of DNS server IP addresses for the virtual network. Leave null to omit; use an empty list to remove existing inline DNS servers."
  type        = list(string)
  default     = null
}

variable "edge_zone" {
  description = "Optional Edge Zone within the Azure region where this virtual network should exist."
  type        = string
  default     = null
}

variable "flow_timeout_in_minutes" {
  description = "Flow timeout in minutes for the virtual network. Valid values are between 4 and 30."
  type        = number
  default     = null

  validation {
    condition = (
      var.flow_timeout_in_minutes == null ||
      (var.flow_timeout_in_minutes >= 4 && var.flow_timeout_in_minutes <= 30)
    )
    error_message = "The flow timeout must be between 4 and 30 minutes."
  }
}

variable "ip_address_pool" {
  description = "Optional Network Manager IP Address Management pool associations. Exactly one of address_space or ip_address_pool must be specified."
  type = list(object({
    id                     = string
    number_of_ip_addresses = string
  }))
  default = null
}

variable "private_endpoint_vnet_policies" {
  description = "Private Endpoint VNet policies for the virtual network. Valid values are Disabled and Basic."
  type        = string
  default     = null

  validation {
    condition = (
      var.private_endpoint_vnet_policies == null ||
      contains(["Disabled", "Basic"], var.private_endpoint_vnet_policies)
    )
    error_message = "The private_endpoint_vnet_policies value must be Disabled or Basic."
  }
}

variable "tags" {
  description = "Map of tags to assign to the virtual network."
  type        = map(string)
  default     = {}
}

variable "timeouts" {
  description = "Timeouts for virtual network create, read, update, and delete operations."
  type = object({
    create = optional(string, "30m")
    read   = optional(string, "5m")
    update = optional(string, "30m")
    delete = optional(string, "30m")
  })
  default = {}
}
