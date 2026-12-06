output "firewall_policy_id" {
  value = {for key, value in azurerm_firewall_policy.firewall_policy : key => value.id}
}