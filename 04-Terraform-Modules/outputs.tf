output "storage_account_name" {
  description = "Storage Account created by the module"
  value       = module.storage_account.storage_account_name
}

output "storage_primary_blob_endpoint" {
  description = "Primary Blob endpoint"
  value       = module.storage_account.primary_blob_endpoint
}
