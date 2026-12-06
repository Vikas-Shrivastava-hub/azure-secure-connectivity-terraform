variable "nsg" {
  type = map(object({
    name    = string
    rg_name = string
    security_rule = map(object({
      name                         = string
      direction                    = string
      access                       = string
      protocol                     = string
      priority                     = string
      source_port_range            = optional(string)
      source_port_ranges           = optional(set(string))
      source_address_prefix        = optional(string)
      source_address_prefixes      = optional(set(string))
      destination_port_range       = optional(string)
      destination_port_ranges      = optional(set(string))
      destination_address_prefix   = optional(string)
      destination_address_prefixes = optional(set(string))
    }))
  }))
}
