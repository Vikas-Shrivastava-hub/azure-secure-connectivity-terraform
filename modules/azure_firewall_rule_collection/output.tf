output "rule_collection_group_id" {
    value = {
        for key, value in azurerm_firewall_policy_rule_collection_group.rule :
        key => value.id
    }
  
}