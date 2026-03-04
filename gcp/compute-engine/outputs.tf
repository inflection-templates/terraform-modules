output "ce-instance-id" {
  description = "compute engine instance id"
  value       = google_compute_instance.compute-engine-instance.instance_id
}

output "ce-instance-public-ip" {
  description = "compute engine instance public ip"
  value       = google_compute_instance.compute-engine-instance.network_interface[0].access_config[*].nat_ip
}

output "ce-instance-private-ip" {
  description = "compute engine instance private ip"
  value       = google_compute_instance.compute-engine-instance.network_interface[0].network_ip
}
