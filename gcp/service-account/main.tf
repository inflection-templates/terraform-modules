resource "google_service_account" "service-account" {
  account_id   = var.service-account-properties.sa-account-id
  display_name = var.service-account-properties.sa-display-name
  description  = var.service-account-properties.sa-description
}

resource "google_project_iam_member" "service-account-iam-member" {
  count = length(var.service-account-properties.sa-roles)

  project = var.service-account-properties.sa-project-id
  role    = var.service-account-properties.sa-roles[count.index]
  member  = "serviceAccount:${google_service_account.service-account.email}"
}

resource "google_service_account_key" "service-account-key" {
  count = var.service-account-properties.sa-key-count

  service_account_id = google_service_account.service-account.name
  key_algorithm      = var.service-account-properties.sa-key-algorithm

  depends_on = [
    google_service_account.service-account
  ]
}
