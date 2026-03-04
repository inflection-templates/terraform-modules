resource "google_service_account" "gke-service-account" {
  account_id   = var.gke-properties.gke-service-account-id
  display_name = var.gke-properties.gke-service-account-display-name
}

resource "google_project_iam_member" "gke-service-account-iam-member" {
  count = length(var.gke-properties.gke-service-account-roles)

  project = var.gke-properties.gke-project-id
  role    = var.gke-properties.gke-service-account-roles[count.index]
  member  = "serviceAccount:${google_service_account.gke-service-account.email}"
}

resource "google_container_cluster" "gke-cluster" {
  name     = var.gke-properties.gke-cluster-name
  location = var.gke-properties.gke-cluster-location

  network    = var.vpc-network-id
  subnetwork = var.vpc-public-subnets[0]

  remove_default_node_pool = true
  initial_node_count       = 1

  deletion_protection = var.gke-properties.gke-cluster-deletion-protection

  depends_on = [
    google_service_account.gke-service-account,
    google_project_iam_member.gke-service-account-iam-member
  ]
}

resource "google_container_node_pool" "gke-node-pool" {
  count = var.gke-properties.gke-node-pool-count

  name       = var.gke-properties.gke-node-pool-name[count.index]
  location   = var.gke-properties.gke-cluster-location
  cluster    = google_container_cluster.gke-cluster.name
  node_count = var.gke-properties.gke-node-pool-node-count

  autoscaling {
    min_node_count = var.gke-properties.gke-node-pool-autoscaling-min-node-count
    max_node_count = var.gke-properties.gke-node-pool-autoscaling-max-node-count
  }

  node_config {
    machine_type    = var.gke-properties.gke-node-pool-machine-type[count.index]
    disk_size_gb    = var.gke-properties.gke-node-pool-disk-size-gb
    disk_type       = var.gke-properties.gke-node-pool-disk-type
    service_account = google_service_account.gke-service-account.email

    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }

  depends_on = [
    google_container_cluster.gke-cluster
  ]
}
