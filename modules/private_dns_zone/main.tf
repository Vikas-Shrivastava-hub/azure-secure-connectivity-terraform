resource "azurerm_private_dns_zone" "dns" {
    for_each = var.dns
    name = each.value.name
    resource_group_name = each.value.rg_name
}