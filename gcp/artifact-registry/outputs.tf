output "ar-repository-id" {
  description = "artifact registry repository id"
  value       = google_artifact_registry_repository.artifact-registry-repository[*].id
}

output "ar-repository-name" {
  description = "artifact registry repository name"
  value       = google_artifact_registry_repository.artifact-registry-repository[*].name
}
