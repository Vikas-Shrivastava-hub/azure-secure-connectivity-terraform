resource "azurerm_subnet_route_table_association" "subnet_association" {
  for_each            = var.route_table_association
  subnet_id           = data.azurerm_subnet.subnet[each.key].id
  route_table_id      = data.azurerm_route_table.route_table[each.key].id
}