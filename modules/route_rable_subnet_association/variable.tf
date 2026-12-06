variable "route_table_association" {
    type = map(object({
        subnet_name      = string
        vnet_name        = string
        rg_name          = string
        route_table_name = string
    }))
}