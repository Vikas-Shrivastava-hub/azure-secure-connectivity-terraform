data "azurerm_resource_group" "rg" {
    for_each = var.policy
    name = each.value.rg_name
}