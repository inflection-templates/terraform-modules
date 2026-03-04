locals {
  # cloud storage properties
  cloud-storage-properties = {
    cs-bucket-name          = "storage-bucket"
    cs-bucket-location      = "ASIA-SOUTH1"
    cs-bucket-storage-class = "STANDARD"
    cs-bucket-force-destroy = true

    cs-bucket-uniform-bucket-level-access = true

    cs-bucket-versioning-enabled = false

    cs-bucket-website-count = 0

    cs-bucket-cors-count           = 0
    cs-bucket-cors-origin          = ["*"]
    cs-bucket-cors-method          = ["GET", "HEAD", "PUT", "POST", "DELETE"]
    cs-bucket-cors-response-header = ["*"]
    cs-bucket-cors-max-age-seconds = 3600

    cs-bucket-public-access-count = 0

    cs-object-count  = 0
    cs-object-name   = ""
    cs-object-source = ""
  }
}
