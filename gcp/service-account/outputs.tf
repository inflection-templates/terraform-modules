output "sa-email" {
  description = "service account email"
  value       = google_service_account.service-account.email
}

output "sa-id" {
  description = "service account id"
  value       = google_service_account.service-account.id
}

output "sa-name" {
  description = "service account name"
  value       = google_service_account.service-account.name
}

output "sa-key" {
  description = "service account key"
  value       = google_service_account_key.service-account-key[*].private_key
  sensitive   = true
}
