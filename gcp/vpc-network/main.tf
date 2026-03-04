resource "google_compute_network" "vpc-network" {
  name                    = var.vpc-network-properties.vpc-network-name
  auto_create_subnetworks = var.vpc-network-properties.vpc-network-auto-create-subnetworks
  routing_mode            = var.vpc-network-properties.vpc-network-routing-mode
}

resource "google_compute_subnetwork" "vpc-public-subnet" {
  count = var.vpc-network-properties.vpc-public-subnet-count

  name                     = "${var.vpc-network-properties.vpc-public-subnet-name}-${count.index + 1}"
  ip_cidr_range            = var.vpc-network-properties.vpc-public-subnet-cidr-ranges[count.index]
  region                   = var.vpc-network-properties.vpc-public-subnet-regions[count.index]
  network                  = google_compute_network.vpc-network.id
  private_ip_google_access = var.vpc-network-properties.vpc-public-subnet-private-ip-google-access
}

resource "google_compute_subnetwork" "vpc-private-subnet" {
  count = var.vpc-network-properties.vpc-private-subnet-count

  name                     = "${var.vpc-network-properties.vpc-private-subnet-name}-${count.index + 1}"
  ip_cidr_range            = var.vpc-network-properties.vpc-private-subnet-cidr-ranges[count.index]
  region                   = var.vpc-network-properties.vpc-private-subnet-regions[count.index]
  network                  = google_compute_network.vpc-network.id
  private_ip_google_access = true
}

resource "google_compute_router" "vpc-router" {
  count = var.vpc-network-properties.vpc-router-count

  name    = var.vpc-network-properties.vpc-router-name
  region  = var.vpc-network-properties.vpc-router-region
  network = google_compute_network.vpc-network.id
}

resource "google_compute_router_nat" "vpc-nat" {
  count = var.vpc-network-properties.vpc-router-count

  name                               = var.vpc-network-properties.vpc-nat-name
  router                             = google_compute_router.vpc-router[count.index].name
  region                             = google_compute_router.vpc-router[count.index].region
  nat_ip_allocate_option             = var.vpc-network-properties.vpc-nat-ip-allocate-option
  source_subnetwork_ip_ranges_to_nat = var.vpc-network-properties.vpc-nat-source-subnetwork-ip-ranges

  depends_on = [
    google_compute_router.vpc-router
  ]
}

resource "google_compute_firewall" "vpc-allow-ingress" {
  count = var.vpc-network-properties.vpc-firewall-ingress-count

  name    = var.vpc-network-properties.vpc-firewall-ingress-name[count.index]
  network = google_compute_network.vpc-network.id

  allow {
    protocol = var.vpc-network-properties.vpc-firewall-ingress-protocol[count.index]
    ports    = var.vpc-network-properties.vpc-firewall-ingress-ports[count.index]
  }

  source_ranges = var.vpc-network-properties.vpc-firewall-ingress-source-ranges[count.index]
  direction     = "INGRESS"
}
