variable "stg" {
  type = map(object({
    name                     = string
    rg_name                  = string
    account_tier             = string
    account_replication_type = string
    public_network_access    = optional(string)

  }))

}
