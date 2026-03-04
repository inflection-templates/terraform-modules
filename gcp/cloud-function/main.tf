resource "google_service_account" "cloud-function-service-account" {
  account_id   = var.cloud-function-properties.cf-service-account-id
  display_name = var.cloud-function-properties.cf-service-account-display-name
}

resource "google_project_iam_member" "cloud-function-service-account-iam-member" {
  count = length(var.cloud-function-properties.cf-service-account-roles)

  project = var.cloud-function-properties.cf-project-id
  role    = var.cloud-function-properties.cf-service-account-roles[count.index]
  member  = "serviceAccount:${google_service_account.cloud-function-service-account.email}"
}

resource "google_storage_bucket" "cloud-function-source-bucket" {
  name          = var.cloud-function-properties.cf-source-bucket-name
  location      = var.cloud-function-properties.cf-source-bucket-location
  force_destroy = true

  uniform_bucket_level_access = true
}

resource "google_storage_bucket_object" "cloud-function-source-object" {
  count = var.cloud-function-properties.cf-function-count

  name   = var.cloud-function-properties.cf-source-object-name[count.index]
  bucket = google_storage_bucket.cloud-function-source-bucket.name
  source = var.cloud-function-properties.cf-source-object-source[count.index]
}

resource "google_cloudfunctions2_function" "cloud-function" {
  count = var.cloud-function-properties.cf-function-count

  name     = var.cloud-function-properties.cf-function-name[count.index]
  location = var.cloud-function-properties.cf-function-location

  build_config {
    runtime     = var.cloud-function-properties.cf-function-runtime[count.index]
    entry_point = var.cloud-function-properties.cf-function-entry-point[count.index]

    source {
      storage_source {
        bucket = google_storage_bucket.cloud-function-source-bucket.name
        object = google_storage_bucket_object.cloud-function-source-object[count.index].name
      }
    }
  }

  service_config {
    max_instance_count    = var.cloud-function-properties.cf-function-max-instance-count[count.index]
    available_memory      = var.cloud-function-properties.cf-function-available-memory[count.index]
    timeout_seconds       = var.cloud-function-properties.cf-function-timeout-seconds[count.index]
    service_account_email = google_service_account.cloud-function-service-account.email

    environment_variables = var.cloud-function-properties.cf-function-environment-variables[count.index]
  }

  depends_on = [
    google_storage_bucket_object.cloud-function-source-object,
    google_service_account.cloud-function-service-account
  ]
}
