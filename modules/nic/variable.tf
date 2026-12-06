variable "nic" {
    type = map(object({
        name = string
        rg_name = string
        subnet_name = string
        vnet_name = string
        ip_configuration = object({
            name = string
            private_ip_address_allocation = string
        })
    }))
}