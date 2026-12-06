output "dns_id" {
    value = {for key, value in azurerm_private_dns_zone.dns : key => value.id}
}