output "resource_group_name" {
  description = "Name of the existing Resource Group"
  value       = data.azurerm_resource_group.existing.name
}

output "storage_account_name" {
  description = "Name of the Storage Account"
  value       = azurerm_storage_account.storage.name
}

output "storage_primary_blob_endpoint" {
  description = "Primary Blob Storage endpoint"
  value       = azurerm_storage_account.storage.primary_blob_endpoint
}
