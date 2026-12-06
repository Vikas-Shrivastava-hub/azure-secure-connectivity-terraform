resource "azurerm_storage_account_network_rules" "stg_network_rules" {
  for_each                   = var.stg_network_rules
  storage_account_id         = data.azurerm_storage_account.stg[each.key].id
  default_action             = each.value.default_action
  bypass                     = lookup(each.value, "bypass", [])
  ip_rules                   = lookup(each.value, "ip_rules", [])
  virtual_network_subnet_ids = var.virtual_network_subnet_ids != null ? [var.virtual_network_subnet_ids[each.value.subnet_key]] : []


}
