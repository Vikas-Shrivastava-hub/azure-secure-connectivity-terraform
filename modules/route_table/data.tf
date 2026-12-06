data "azurerm_resource_group" "rg" {
    for_each = var.route_table
    name = each.value.rg_name
}