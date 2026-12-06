variable "pe" {
  type = map(object({
    name        = string
    rg_name     = string
    subnet_key  = string
    storage_key = string
    dns_key     = string
    private_service_connection = object({
      name                 = string
      is_manual_connection = bool
      subresource_name     = optional(list(string))

    })
    private_dns_zone_group = object({
      name = string
    })
  }))

}
variable "subnet_id" {
  type = map(string)

}
variable "private_connection_resource_id" {
  type = map(string)
}
variable "dns_id" {
  type = map(string)

}
