output "storage_id" {
    value = { for key, value in azurerm_storage_account.stg : key => value.id}
  
}