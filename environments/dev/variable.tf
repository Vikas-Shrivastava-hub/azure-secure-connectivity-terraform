variable "rg" {
  type = map(object({
    name     = string
    location = string
  }))
}
variable "vnet" {
  type = map(object({
    name          = string
    rg_name       = string
    address_space = list(string)
  }))
}
variable "subnet" {
  type = map(object({
    name             = string
    rg_name          = string
    vnet_name        = string
    address_prefixes = list(string)
    service_endpoint = optional(map(object({
      service = string
    })), {})
  }))
}
variable "dns" {
  type = map(object({
    name    = string
    rg_name = string
  }))
}
variable "stg" {
  type = map(object({
    name                     = string
    rg_name                  = string
    account_tier             = string
    account_replication_type = string
    public_network_access    = optional(string)

  }))

}
variable "pe" {
  type = map(object({
    name        = string
    rg_name     = string
    subnet_key  = string
    storage_key = string
    dns_key     = string
    private_service_connection = object({
      name                 = string
      is_manual_connection = bool
      subresource_name     = optional(list(string))

    })
    private_dns_zone_group = object({
      name = string
    })
  }))

}
variable "dns_link" {
  type = map(object({
    name     = string
    dns_key  = string
    vnet_key = string
  }))

}
variable "nic" {
  type = map(object({
    name        = string
    rg_name     = string
    subnet_name = string
    vnet_name   = string
    ip_configuration = object({
      name                          = string
      private_ip_address_allocation = string
    })
  }))
}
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
variable "policy" {
  type = map(object({
    name    = string
    rg_name = string
    sku     = optional(string)
  }))
}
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
variable "firewall" {
  type = map(object({
    name              = string
    rg_name           = string
    sku_name          = string
    sku_tier          = string
    ip_subnet_key     = optional(string)
    ip_public_key     = optional(string)
    manage_subnet_key = optional(string)
    manage_public_key = optional(string)
    policy_key        = optional(string)
    ip_configuration = optional(object({
      name = string
    }))

    dns_servers       = optional(list(string))
    dns_proxy_enabled = optional(bool)
    private_ip_ranges = optional(list(string))

    management_ip_configuration = optional(object({
      name = string
    }))

    threat_intel_mode = optional(string)

    virtual_hub = optional(object({
      public_ip_count = optional(number)
    }))

    zones = optional(list(string))
  }))
}
variable "pip" {
  type = map(object({
    name              = string
    rg_name           = string
    allocation_method = string
  }))
}
variable "vnet_peer" {
  type = map(object({
    name            = string
    rg_name         = string
    vnet_name       = string
    remote_vnet_key = string
  }))

}
variable "vm" {
  type = map(object({
    name           = string
    rg_name        = string
    kv_rg_name     = string
    key_vault_name = string
    secret_name    = string
    nic_name       = string
    vm_size        = string
    storage_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    storage_os_disk = object({
      name              = string
      caching           = string
      create_option     = string
      managed_disk_type = string
    })
    os_profile = object({
      computer_name  = string
      admin_username = string
    })
    os_profile_linux_config = object({
      disabled_password_authentication = bool
    })
  }))
}
variable "nsg_association" {
  type = map(object({
    subnet_name = string
    vnet_name   = string
    rg_name     = string
    nsg_name    = string
  }))

}
variable "route_table" {
  type = map(object({
    name         = string
    rg_name      = string
    firewall_key = optional(string)
    route = optional(list(object({
      name           = string
      address_prefix = string
      next_hop_type  = string
    })))
    bgp_route_propagation_enabled = optional(bool)
  }))

}
variable "route_table_association" {
  type = map(object({
    subnet_name      = string
    vnet_name        = string
    rg_name          = string
    route_table_name = string
  }))
}
variable "stg_network_rules" {
  type = map(object({
    default_action = string
    stg_name       = string
    rg_name        = string
    bypass         = optional(list(string))
    ip_rules       = optional(list(string))
    subnet_key     = optional(string)
  }))
}


