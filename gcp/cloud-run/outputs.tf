output "cloud-run-service-uri" {
  description = "cloud run service uri"
  value       = google_cloud_run_v2_service.cloud-run-service.uri
}

output "cloud-run-service-name" {
  description = "cloud run service name"
  value       = google_cloud_run_v2_service.cloud-run-service.name
}
