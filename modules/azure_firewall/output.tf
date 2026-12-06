output "private_ip" {
    value = {for key, value in azurerm_firewall.firewall : key => value.ip_configuration[0].private_ip_address}
  
}