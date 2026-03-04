locals {
  # cloud function properties
  cloud-function-properties = {
    cf-project-id = ""

    cf-service-account-id           = "cloud-function-sa"
    cf-service-account-display-name = "Cloud Function Service Account"
    cf-service-account-roles = [
      "roles/cloudfunctions.invoker",
      "roles/logging.logWriter"
    ]

    cf-source-bucket-name     = "cloud-function-source-bucket"
    cf-source-bucket-location = "ASIA-SOUTH1"

    cf-function-count    = 1
    cf-function-name     = ["cloud-function"]
    cf-function-location = "asia-south1"

    cf-source-object-name   = ["cloud-function-source.zip"]
    cf-source-object-source = ["./cloud-functions/cloud-function-source.zip"]

    cf-function-runtime     = ["python312"]
    cf-function-entry-point = ["main"]

    cf-function-max-instance-count = [1]
    cf-function-available-memory   = ["256M"]
    cf-function-timeout-seconds    = [60]

    cf-function-environment-variables = [
      {
        CLUSTER_NAME       = "dev"
        DEFAULT_TASK_COUNT = "1"
      }
    ]
  }
}
