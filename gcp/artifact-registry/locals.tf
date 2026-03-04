locals {
  # artifact registry properties
  artifact-registry-properties = {
    ar-repository-count              = 1
    ar-repository-id                 = ["artifact-registry"]
    ar-repository-location           = "asia-south1"
    ar-repository-format             = ["DOCKER"] # DOCKER, MAVEN, NPM, PYTHON, GO, APT, YUM
    ar-repository-mode               = "STANDARD_REPOSITORY"
    ar-repository-cleanup-policy-dry-run = false
  }
}
