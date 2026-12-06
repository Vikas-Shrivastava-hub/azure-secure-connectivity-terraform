data "azurerm_subnet" "subnet" {
  for_each            = var.route_table_association
  name                = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name = each.value.rg_name
}
data "azurerm_route_table" "route_table" {
  for_each            = var.route_table_association
  name                = each.value.route_table_name
  resource_group_name = each.value.rg_name
}