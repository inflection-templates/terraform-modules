output "cdn-backend-bucket-id" {
  description = "cloud cdn backend bucket id"
  value       = google_compute_backend_bucket.cdn-backend-bucket.id
}

output "cdn-url-map-id" {
  description = "cloud cdn url map id"
  value       = google_compute_url_map.cdn-url-map.id
}
