variable "dns_link" {
    type = map(object({
        name = string
        dns_key = string
        vnet_key = string
    }))
  
}
variable "dns_zone_id" {
    type = map(string)
}
variable "virtual_network_id" {
    type = map(string)
}