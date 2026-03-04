output "static-ip-address" {
  description = "static ip address"
  value       = google_compute_address.static-ip.address
}

output "static-ip-id" {
  description = "static ip id"
  value       = google_compute_address.static-ip.id
}

output "static-ip-self-link" {
  description = "static ip self link"
  value       = google_compute_address.static-ip.self_link
}
