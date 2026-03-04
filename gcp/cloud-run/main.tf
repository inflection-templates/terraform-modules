resource "google_cloud_run_v2_service" "cloud-run-service" {
  name     = var.cloud-run-properties.cr-service-name
  location = var.cloud-run-properties.cr-service-location
  ingress  = var.cloud-run-properties.cr-service-ingress

  template {
    scaling {
      min_instance_count = var.cloud-run-properties.cr-template-scaling-min-instance-count
      max_instance_count = var.cloud-run-properties.cr-template-scaling-max-instance-count
    }

    containers {
      name  = var.cloud-run-properties.cr-template-container-name
      image = var.cloud-run-properties.cr-template-container-image

      ports {
        container_port = var.cloud-run-properties.cr-template-container-port
      }

      resources {
        limits = {
          cpu    = var.cloud-run-properties.cr-template-container-cpu
          memory = var.cloud-run-properties.cr-template-container-memory
        }
      }

      dynamic "env" {
        for_each = var.cloud-run-properties.cr-template-container-env-vars
        content {
          name  = env.value.name
          value = env.value.value
        }
      }
    }

    dynamic "vpc_access" {
      for_each = var.cloud-run-properties.cr-vpc-access-count == 1 ? [1] : []
      content {
        network_interfaces {
          network    = var.vpc-network-id
          subnetwork = var.vpc-public-subnets[0]
        }
        egress = var.cloud-run-properties.cr-vpc-access-egress
      }
    }
  }
}

resource "google_cloud_run_v2_service_iam_member" "cloud-run-service-iam-member" {
  count = var.cloud-run-properties.cr-allow-unauthenticated ? 1 : 0

  name     = google_cloud_run_v2_service.cloud-run-service.name
  location = google_cloud_run_v2_service.cloud-run-service.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}
