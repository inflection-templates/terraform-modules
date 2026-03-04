resource "google_artifact_registry_repository" "artifact-registry-repository" {
  count = var.artifact-registry-properties.ar-repository-count

  repository_id = var.artifact-registry-properties.ar-repository-id[count.index]
  location      = var.artifact-registry-properties.ar-repository-location
  format        = var.artifact-registry-properties.ar-repository-format[count.index]
  mode          = var.artifact-registry-properties.ar-repository-mode

  cleanup_policy_dry_run = var.artifact-registry-properties.ar-repository-cleanup-policy-dry-run
}
