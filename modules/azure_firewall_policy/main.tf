resource "azurerm_firewall_policy" "firewall_policy" {
    for_each = var.policy
    name = each.value.name
    resource_group_name = data.azurerm_resource_group.rg[each.key].name
    location = data.azurerm_resource_group.rg[each.key].location
    sku = lookup(each.value, "sku", null)
}