locals {
  # cloud run properties
  cloud-run-properties = {
    cr-service-name     = "cloud-run-service"
    cr-service-location = "asia-south1"
    cr-service-ingress  = "INGRESS_TRAFFIC_ALL"

    cr-template-scaling-min-instance-count = 0
    cr-template-scaling-max-instance-count = 1

    cr-template-container-name = "nginx-container"
    # cr-template-container-image  = "${local.ar-repository-name}/nginx:latest"
    cr-template-container-port   = 80
    cr-template-container-cpu    = "1"
    cr-template-container-memory = "512Mi"

    cr-template-container-env-vars = []

    cr-vpc-access-count  = 0
    cr-vpc-access-egress = "PRIVATE_RANGES_ONLY"

    cr-allow-unauthenticated = true
  }
}
