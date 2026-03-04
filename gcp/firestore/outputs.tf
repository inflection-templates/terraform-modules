output "fs-database-name" {
  description = "firestore database name"
  value       = google_firestore_database.firestore-database.name
}

output "fs-database-id" {
  description = "firestore database id"
  value       = google_firestore_database.firestore-database.id
}
