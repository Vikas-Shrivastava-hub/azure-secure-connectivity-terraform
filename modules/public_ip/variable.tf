variable "pip" {
  type = map(object({
    name              = string
    rg_name           = string
    allocation_method = string
  }))
}
