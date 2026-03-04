output "csql-instance-connection-name" {
  description = "cloud sql instance connection name"
  value       = google_sql_database_instance.cloud-sql-instance[*].connection_name
}

output "csql-instance-public-ip" {
  description = "cloud sql instance public ip address"
  value       = google_sql_database_instance.cloud-sql-instance[*].public_ip_address
}

output "csql-instance-private-ip" {
  description = "cloud sql instance private ip address"
  value       = google_sql_database_instance.cloud-sql-instance[*].private_ip_address
}
