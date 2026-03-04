output "ssl-certificate-id" {
  description = "ssl certificate id"
  value       = google_compute_managed_ssl_certificate.ssl-certificate[*].id
}

output "dns-managed-zone-name-servers" {
  description = "dns managed zone name servers"
  value       = google_dns_managed_zone.dns-managed-zone[*].name_servers
}

output "dns-managed-zone-name" {
  description = "dns managed zone name"
  value       = google_dns_managed_zone.dns-managed-zone[*].name
}
