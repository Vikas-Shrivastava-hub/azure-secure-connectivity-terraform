resource "azurerm_storage_account_network_rule" "storage_network_rule" {
    for_each = var.stg_network_rule
    storage_account_id = data.azurerm_storage_account.stg.id
    default_action = each.value.default_action
    bypass = lookup(each.value, "bypass", null)
    ip_rules = lookup(each.value,"ip_rules", [])

}