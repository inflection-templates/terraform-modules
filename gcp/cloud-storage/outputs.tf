output "cs-bucket-name" {
  description = "cloud storage bucket name"
  value       = google_storage_bucket.storage-bucket.name
}

output "cs-bucket-url" {
  description = "cloud storage bucket url"
  value       = google_storage_bucket.storage-bucket.url
}

output "cs-bucket-self-link" {
  description = "cloud storage bucket self link"
  value       = google_storage_bucket.storage-bucket.self_link
}
