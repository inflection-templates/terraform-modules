locals {
  # vpc-network-id     = module.vpc-network.vpc-network-id
  # vpc-public-subnets = module.vpc-network.vpc-public-subnets

  # gke properties
  gke-properties = {
    gke-project-id = ""

    gke-service-account-id           = "gke-service-account"
    gke-service-account-display-name = "GKE Service Account"
    gke-service-account-roles = [
      "roles/container.nodeServiceAccount",
      "roles/artifactregistry.reader"
    ]

    gke-cluster-name                = "gke-cluster"
    gke-cluster-location            = "asia-south1"
    gke-cluster-deletion-protection = false

    gke-node-pool-count                      = 1
    gke-node-pool-name                       = ["gke-node-pool"]
    gke-node-pool-machine-type               = ["e2-medium"]
    gke-node-pool-node-count                 = 1
    gke-node-pool-autoscaling-min-node-count = 1
    gke-node-pool-autoscaling-max-node-count = 1
    gke-node-pool-disk-size-gb               = 50
    gke-node-pool-disk-type                  = "pd-standard"
  }
}
