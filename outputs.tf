output "storage_account_name" {
  description = "Nazwa Storage Account"
  value       = azurerm_storage_account.files.name
}

output "file_urls_with_sas" {
  description = "Adresy plików z tokenami SAS"
  value = {
    for filename, blob in azurerm_storage_blob.shared_files :
    filename => "${blob.url}?${data.azurerm_storage_account_sas.files_sas.sas}"
  }
  sensitive = true
}

output "sas_token" {
  description = "Token SAS do plików"
  value       = data.azurerm_storage_account_sas.files_sas.sas
  sensitive   = true
}
