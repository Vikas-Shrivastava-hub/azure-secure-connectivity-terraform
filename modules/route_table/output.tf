output "route_table_id" {
    value = {for key, value in azurerm_route_table.routes : key => value.id}
}