output "public_ip_id" {
  value = {for key, value in azurerm_public_ip.pip :
  key => value.id}
}