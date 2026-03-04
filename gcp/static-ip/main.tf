resource "google_compute_address" "static-ip" {
  name         = var.static-ip-properties.static-ip-name
  region       = var.static-ip-properties.static-ip-region
  address_type = var.static-ip-properties.static-ip-address-type
  network_tier = var.static-ip-properties.static-ip-network-tier
}
