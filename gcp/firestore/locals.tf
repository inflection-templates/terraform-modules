locals {
  # firestore properties
  firestore-properties = {
    fs-database-name                        = "(default)"
    fs-database-location-id                 = "asia-south1"
    fs-database-type                        = "FIRESTORE_NATIVE" # FIRESTORE_NATIVE, DATASTORE_MODE
    fs-database-concurrency-mode            = "PESSIMISTIC"
    fs-database-app-engine-integration-mode = "DISABLED"
    fs-database-deletion-policy             = "DELETE"

    fs-index-count       = 0
    fs-index-collection  = ["collection"]
    fs-index-query-scope = ["COLLECTION"]
    fs-index-fields = [
      [
        {
          field_path = "field1"
          order      = "ASCENDING"
        },
        {
          field_path = "field2"
          order      = "DESCENDING"
        }
      ]
    ]
  }
}
