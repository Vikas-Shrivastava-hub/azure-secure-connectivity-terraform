variable "route_table" {
  type = map(object({
    name         = string
    rg_name      = string
    firewall_key = optional(string)
    route = optional(list(object({
      name                   = string
      address_prefix         = string
      next_hop_type          = string
    })))
    bgp_route_propagation_enabled = optional(bool)
  }))

}
variable "next_hop" {
  default = null

}
