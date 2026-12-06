rg = {
  rg_hub = {
    name     = "rg-network-hub-dev"
    location = "centralindia"
  }
  rg_spoke = {
    name     = "rg-network-spoke-dev"
    location = "centralindia"
  }
  rg3 = {
    name     = "testing-rg"
    location = "centralindia"
  }
}
vnet = {
  hub_vnet = {
    name          = "vnet-hub-dev"
    rg_name       = "rg-network-hub-dev"
    address_space = ["10.0.0.0/16"]
  }
  spoke_vnet = {
    name          = "vnet-spoke-dev"
    rg_name       = "rg-network-spoke-dev"
    address_space = ["10.1.0.0/16"]
  }
}
subnet = {
  hub_subnet_1 = {
    name             = "AzureFirewallSubnet"
    rg_name          = "rg-network-hub-dev"
    vnet_name        = "vnet-hub-dev"
    address_prefixes = ["10.0.1.0/26"]
  }
  hub_subnet_2 = {
    name             = "AzureFirewallManagementSubnet"
    rg_name          = "rg-network-hub-dev"
    vnet_name        = "vnet-hub-dev"
    address_prefixes = ["10.0.2.0/26"]
  }
  spoke_subnet_1 = {
    name             = "snet-vm-dev"
    rg_name          = "rg-network-spoke-dev"
    vnet_name        = "vnet-spoke-dev"
    address_prefixes = ["10.1.1.0/24"]
    service_endpoint = {
      endpoint1 = {
        service = "Microsoft.Storage"
      }
    }
  }
  spoke_subnet_2 = {
    name             = "snet-pe-dev"
    rg_name          = "rg-network-spoke-dev"
    vnet_name        = "vnet-spoke-dev"
    address_prefixes = ["10.1.2.0/24"]
  }

}
dns = {
  dns1 = {
    name    = "privatelink.blob.core.windows.net"
    rg_name = "rg-network-spoke-dev"
  }
}
stg = {
  stg1 = {
    name                     = "servicestorageaccount"
    rg_name                  = "rg-network-spoke-dev"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
  stg2 = {
    name                     = "privatestorageaccount"
    rg_name                  = "rg-network-spoke-dev"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    public_network_access    = "Disabled"
  }
}
pe = {
  pe1 = {
    name        = "pe-storage-blob-dev"
    rg_name     = "rg-network-spoke-dev"
    subnet_key  = "spoke_subnet_2"
    storage_key = "stg2"
    dns_key     = "dns1"
    private_service_connection = {
      name                 = "pe-service-connection"
      is_manual_connection = false
      subresource_name     = ["blob"]
    }
    private_dns_zone_group = {
      name = "dns_zone_group"
    }
  }
}
dns_link = {
  link = {
    name     = "dns-spoke-vnet-link"
    dns_key  = "dns1"
    vnet_key = "spoke_vnet"
  }
}
nic = {
  nic1 = {
    name        = "nic-spoke-vm-dev-01"
    rg_name     = "rg-network-spoke-dev"
    subnet_name = "snet-vm-dev"
    vnet_name   = "vnet-spoke-dev"
    ip_configuration = {
      name                          = "ip-config-vm-dev"
      private_ip_address_allocation = "Dynamic"
    }
  }
}
nsg = {
  nsg1 = {
    name    = "nsg-spoke-vm-dev"
    rg_name = "rg-network-spoke-dev"
    security_rule = {
      rules1 = {
        name                       = "Allow-HTTPS-PE"
        direction                  = "Outbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        priority                   = "110"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "10.1.1.0/24"
        destination_address_prefix = "10.1.2.0/24"

      }
      rules2 = {
        name                       = "Allow-HTTPs-SE"
        direction                  = "Outbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        priority                   = "120"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "10.1.1.0/24"
        destination_address_prefix = "Storage.CentralIndia"

      }
    }
  }
}
policy = {
  policy1 = {
    name    = "firewall_policy_hub_dev"
    rg_name = "rg-network-hub-dev"
    sku     = "Basic"
  }
}
rule_collection = {
  rcg1 = {
    name       = "rcg-hub-dev"
    policy_key = "policy1"
    priority   = 100

    application_rule_collection = {

      app1 = {
        name     = "arc-deny-web-dev"
        action   = "Deny"
        priority = 100

        rule = {
          rule1 = {
            name             = "deny-youtube"
            description      = "Block YouTube access from spoke VM subnet"
            source_addresses = ["10.1.1.0/24"]

            destination_fqdns = [
              "youtube.com",
              "*.youtube.com",
              "*.googlevideo.com",
              "*.ytimg.com"
            ]

            protocols = [
              {
                type = "Http"
                port = 80
              },
              {
                type = "Https"
                port = 443
              }
            ]
          }
        }
      }

      app2 = {
        name     = "arc-allow-web-dev"
        action   = "Allow"
        priority = 200

        rule = {
          rule1 = {
            name              = "allow-web-browsing"
            description       = "Allow remaining HTTP and HTTPS traffic"
            source_addresses  = ["10.1.1.0/24"]
            destination_fqdns = ["*"]

            protocols = [
              {
                type = "Http"
                port = 80
              },
              {
                type = "Https"
                port = 443
              }
            ]
          }
        }
      }
    }
  }
}
firewall = {
  firewall1 = {
    name              = "firewall-hub-dev"
    rg_name           = "rg-network-hub-dev"
    sku_name          = "AZFW_VNet"
    sku_tier          = "Basic"
    policy_key        = "policy1"
    ip_subnet_key     = "hub_subnet_1"
    manage_subnet_key = "hub_subnet_2"
    ip_public_key     = "pip1"
    manage_public_key = "pip2"
    ip_configuration = {
      name = "firewall-ip"
    }
    management_ip_configuration = {
      name = "management-firewall-ip"
    }
  }
}
pip = {
  pip1 = {
    name              = "public-ip-firewall-dev"
    rg_name           = "rg-network-hub-dev"
    allocation_method = "Static"
  }
  pip2 = {
    name              = "public-ip-firewall-manage-dev"
    rg_name           = "rg-network-hub-dev"
    allocation_method = "Static"
  }
}
vnet_peer = {
  hub-to-spoke = {
    name            = "hub-to-spoke-peer"
    rg_name         = "rg-network-hub-dev"
    vnet_name       = "vnet-hub-dev"
    remote_vnet_key = "spoke_vnet"
  }
  spoke-to-hub = {
    name            = "spoke-to-hub-peer"
    rg_name         = "rg-network-spoke-dev"
    vnet_name       = "vnet-spoke-dev"
    remote_vnet_key = "hub_vnet"
  }
}
vm = {
  vm1 = {
    name           = "mono-frontend-dev-vm"
    rg_name        = "rg-network-spoke-dev"
    nic_name       = "nic-spoke-vm-dev-01"
    vm_size        = "Standard_D2als_v6"
    kv_rg_name     = "mono-dev-shared-rg"
    key_vault_name = "mono-shared-kv"
    secret_name    = "mono-frontend-dev-vm-secret"
    storage_image_reference = {
      publisher = "Canonical"
      offer     = "ubuntu-24_04-lts"
      sku       = "server"
      version   = "latest"
    }
    storage_os_disk = {
      name              = "mono-frontend-dev-vm-os-disk"
      caching           = "ReadWrite"
      create_option     = "FromImage"
      managed_disk_type = "Standard_LRS"
    }
    os_profile = {
      computer_name  = "mono-frontend-dev-vm"
      admin_username = "forntendvm1"

    }
    os_profile_linux_config = {
      disabled_password_authentication = false
    }
  }
}
nsg_association = {
  association = {
    subnet_name = "snet-vm-dev"
    vnet_name   = "vnet-spoke-dev"
    rg_name     = "rg-network-spoke-dev"
    nsg_name    = "nsg-spoke-vm-dev"
  }
}
route_table = {
  rt1 = {
    name                          = "rt-spoke-dev"
    rg_name                       = "rg-network-spoke-dev"
    firewall_key                  = "firewall1"
    bgp_route_propagation_enabled = false

    route = [
      {
        name           = "route-to-firewall"
        address_prefix = "0.0.0.0/0"
        next_hop_type  = "VirtualAppliance"
      }
    ]
  }
}
route_table_association = {
  association = {
    subnet_name      = "snet-vm-dev"
    vnet_name        = "vnet-spoke-dev"
    rg_name          = "rg-network-spoke-dev"
    route_table_name = "rt-spoke-dev"
  }
}
stg_network_rules = {
  rule1 = {
    default_action = "Deny"
    stg_name       = "servicestorageaccount"
    rg_name        = "rg-network-spoke-dev"
    bypass         = ["None"]
    subnet_key     = "spoke_subnet_1"
  }
}
