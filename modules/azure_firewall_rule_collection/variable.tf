variable "rule_collection" {

  type = map(object({
    name       = string
    policy_key = string
    priority   = number

    # Application Rule Collection

    application_rule_collection = optional(map(object({
      name     = string
      action   = string
      priority = number

      rule = map(object({
        name                  = string
        description           = optional(string)
        source_addresses      = optional(list(string))
        source_ip_groups      = optional(list(string))
        destination_addresses = optional(list(string))
        destination_fqdns     = optional(list(string))
        destination_fqdn_tags = optional(list(string))

        protocols = optional(list(object({
          type = string
          port = number
        })), [])
      }))
    })), {})

    # Network Rule Collection

    network_rule_collection = optional(map(object({
      name     = string
      action   = string
      priority = number

      rule = map(object({
        name                  = string
        description           = optional(string)
        protocols             = list(string)
        destination_ports     = list(string)
        source_addresses      = optional(list(string))
        source_ip_groups      = optional(list(string))
        destination_addresses = optional(list(string))
        destination_ip_groups = optional(list(string))
        destination_fqdns     = optional(list(string))
      }))
    })), {})

    # NAT Rule Collection

    nat_rule_collection = optional(map(object({
      name     = string
      action   = string
      priority = number

      rule = map(object({
        name                = string
        description         = optional(string)
        protocols           = list(string)
        source_addresses    = optional(list(string))
        source_ip_groups    = optional(list(string))
        destination_address = optional(string)
        destination_ports   = optional(list(string))
        translated_address  = optional(string)
        translated_fqdn     = optional(string)
        translated_port     = string
      }))
    })), {})
  }))
}

variable "policy_id" {
  type = map(string)
}
