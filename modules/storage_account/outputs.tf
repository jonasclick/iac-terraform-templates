output "name" {
  value       = azurerm_storage_account.storage.name
  description = "Name of Storage Account"
}

output "primary_access_key" {
  value       = azurerm_storage_account.storage.primary_access_key
  description = "Primary Access Key of storage account"
}