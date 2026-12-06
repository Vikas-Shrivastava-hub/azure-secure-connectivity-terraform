resource "azurerm_virtual_network_peering" "vnet_peer" {
    for_each = var.vnet_peer
    name = each.value.name 
    resource_group_name = each.value.rg_name
    virtual_network_name = each.value.vnet_name
    remote_virtual_network_id = var.remote_vnet_id[each.value.remote_vnet_key]

}