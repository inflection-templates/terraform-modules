output "lb-global-address" {
  description = "load balancer global ip address"
  value       = google_compute_global_address.lb-global-address.address
}

output "lb-backend-service-id" {
  description = "load balancer backend service id"
  value       = google_compute_backend_service.lb-backend-service.id
}

output "lb-url-map-id" {
  description = "load balancer url map id"
  value       = google_compute_url_map.lb-url-map.id
}
