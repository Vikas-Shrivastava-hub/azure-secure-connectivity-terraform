resource "azurerm_private_endpoint" "pe" {
  for_each            = var.pe
  name                = each.value.name
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = data.azurerm_resource_group.rg[each.key].location
  subnet_id           = var.subnet_id[each.value.subnet_key]
  private_service_connection {
    name                           = each.value.private_service_connection.name
    is_manual_connection           = each.value.private_service_connection.is_manual_connection
    private_connection_resource_id = var.private_connection_resource_id[each.value.storage_key]
    subresource_names              = lookup(each.value.private_service_connection, "subresource_name", [])
  }
  private_dns_zone_group {
    name                 = each.value.private_dns_zone_group.name
    private_dns_zone_ids = [var.dns_id[each.value.dns_key]]
  }
}
