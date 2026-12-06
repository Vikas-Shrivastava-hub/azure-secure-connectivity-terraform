variable "stg_network_rule" {
    type = map(object({
        default_action = string
        bypass = string
        ip_rules = string
    }))
}