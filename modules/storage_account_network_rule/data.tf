data "azurerm_storage_account" "stg" {
  for_each            = var.stg_network_rules
  name                = each.value.stg_name
  resource_group_name = each.value.rg_name
}
