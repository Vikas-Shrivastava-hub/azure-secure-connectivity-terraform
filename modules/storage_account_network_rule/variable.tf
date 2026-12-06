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
variable "virtual_network_subnet_ids" {
  type = map(string)
  default = null
}
