resource "azurerm_private_dns_zone_virtual_network_link" "dns_link" {
    for_each = var.dns_link
    name = each.value.name
    private_dns_zone_id = var.dns_zone_id[each.value.dns_key]
    virtual_network_id = var.virtual_network_id[each.value.vnet_key]
}