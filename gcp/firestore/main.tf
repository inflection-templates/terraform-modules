resource "google_firestore_database" "firestore-database" {
  name                        = var.firestore-properties.fs-database-name
  location_id                 = var.firestore-properties.fs-database-location-id
  type                        = var.firestore-properties.fs-database-type
  concurrency_mode            = var.firestore-properties.fs-database-concurrency-mode
  app_engine_integration_mode = var.firestore-properties.fs-database-app-engine-integration-mode
  deletion_policy             = var.firestore-properties.fs-database-deletion-policy
}

resource "google_firestore_index" "firestore-index" {
  count = var.firestore-properties.fs-index-count

  collection  = var.firestore-properties.fs-index-collection[count.index]
  database    = google_firestore_database.firestore-database.name
  query_scope = var.firestore-properties.fs-index-query-scope[count.index]

  dynamic "fields" {
    for_each = var.firestore-properties.fs-index-fields[count.index]
    content {
      field_path = fields.value.field_path
      order      = fields.value.order
    }
  }

  depends_on = [
    google_firestore_database.firestore-database
  ]
}
