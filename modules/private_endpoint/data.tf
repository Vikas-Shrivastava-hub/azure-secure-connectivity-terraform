data "azurerm_resource_group" "rg" {
    for_each = var.pe
    name = each.value.rg_name
}