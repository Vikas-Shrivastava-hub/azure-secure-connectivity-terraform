variable "vnet_peer" {
    type = map(object({
        name = string
        rg_name = string
        vnet_name = string
        remote_vnet_key = string
    }))
  
}
variable "remote_vnet_id" {
    type = map(string)
}