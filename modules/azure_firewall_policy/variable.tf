variable "policy" {
  type = map(object({
    name    = string
    rg_name = string
    sku     = optional(string)
  }))
}
