resource "google_compute_firewall" "compute-engine-firewall" {
  name    = var.compute-engine-properties.ce-firewall-name
  network = var.vpc-network-id

  allow {
    protocol = "tcp"
    ports    = var.compute-engine-properties.ce-firewall-allow-ports
  }

  source_ranges = var.compute-engine-properties.ce-firewall-source-ranges
  target_tags   = var.compute-engine-properties.ce-firewall-target-tags
}

resource "google_compute_instance" "compute-engine-instance" {
  name         = var.compute-engine-properties.ce-instance-name
  machine_type = var.compute-engine-properties.ce-instance-machine-type
  zone         = var.compute-engine-properties.ce-instance-zone

  tags = var.compute-engine-properties.ce-instance-tags

  boot_disk {
    initialize_params {
      image = var.compute-engine-properties.ce-instance-boot-disk-image
      size  = var.compute-engine-properties.ce-instance-boot-disk-size
      type  = var.compute-engine-properties.ce-instance-boot-disk-type
    }
  }

  network_interface {
    subnetwork = var.vpc-public-subnets[0]

    dynamic "access_config" {
      for_each = var.compute-engine-properties.ce-instance-assign-public-ip ? [1] : []
      content {}
    }
  }

  metadata = {
    ssh-keys = var.compute-engine-properties.ce-instance-ssh-key-count == 1 ? "${var.compute-engine-properties.ce-instance-ssh-username}:${file(var.compute-engine-properties.ce-instance-ssh-public-key)}" : null
  }

  metadata_startup_script = file(var.compute-engine-properties.ce-instance-startup-script)

  depends_on = [
    google_compute_firewall.compute-engine-firewall
  ]
}
