resource "google_storage_bucket" "storage-bucket" {
  name          = var.cloud-storage-properties.cs-bucket-name
  location      = var.cloud-storage-properties.cs-bucket-location
  storage_class = var.cloud-storage-properties.cs-bucket-storage-class
  force_destroy = var.cloud-storage-properties.cs-bucket-force-destroy

  uniform_bucket_level_access = var.cloud-storage-properties.cs-bucket-uniform-bucket-level-access

  versioning {
    enabled = var.cloud-storage-properties.cs-bucket-versioning-enabled
  }

  dynamic "website" {
    for_each = var.cloud-storage-properties.cs-bucket-website-count == 1 ? [1] : []
    content {
      main_page_suffix = "index.html"
      not_found_page   = "error.html"
    }
  }

  dynamic "cors" {
    for_each = var.cloud-storage-properties.cs-bucket-cors-count == 1 ? [1] : []
    content {
      origin          = var.cloud-storage-properties.cs-bucket-cors-origin
      method          = var.cloud-storage-properties.cs-bucket-cors-method
      response_header = var.cloud-storage-properties.cs-bucket-cors-response-header
      max_age_seconds = var.cloud-storage-properties.cs-bucket-cors-max-age-seconds
    }
  }
}

resource "google_storage_bucket_iam_member" "storage-bucket-iam-member" {
  count = var.cloud-storage-properties.cs-bucket-public-access-count

  bucket = google_storage_bucket.storage-bucket.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

resource "google_storage_bucket_object" "storage-bucket-object" {
  count = var.cloud-storage-properties.cs-object-count

  name   = var.cloud-storage-properties.cs-object-name
  bucket = google_storage_bucket.storage-bucket.name
  source = var.cloud-storage-properties.cs-object-source
}
