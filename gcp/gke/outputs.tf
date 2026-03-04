output "gke-cluster-name" {
  description = "gke cluster name"
  value       = google_container_cluster.gke-cluster.name
}

output "gke-cluster-endpoint" {
  description = "gke cluster endpoint"
  value       = google_container_cluster.gke-cluster.endpoint
}

output "gke-cluster-ca-certificate" {
  description = "gke cluster ca certificate"
  value       = google_container_cluster.gke-cluster.master_auth[0].cluster_ca_certificate
}
