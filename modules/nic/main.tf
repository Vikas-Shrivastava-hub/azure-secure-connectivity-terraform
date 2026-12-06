resource "azurerm_network_interface" "nic" {
    for_each = var.nic
    name = each.value.name
    location = data.azurerm_resource_group.rg[each.key].location
    resource_group_name = data.azurerm_resource_group.rg[each.key].name
    ip_configuration {
      name = each.value.ip_configuration.name
      subnet_id = data.azurerm_subnet.subnet[each.key].id
      private_ip_address_allocation = each.value.ip_configuration.private_ip_address_allocation
    }
}