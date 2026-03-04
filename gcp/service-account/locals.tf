locals {
  # service account properties
  service-account-properties = {
    sa-project-id   = ""
    sa-account-id   = "service-account"
    sa-display-name = "Service Account"
    sa-description  = "Service account for application"

    sa-roles = [
      "roles/viewer"
    ]

    sa-key-count     = 0
    sa-key-algorithm = "KEY_ALG_RSA_2048"
  }
}
