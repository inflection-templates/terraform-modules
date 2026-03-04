locals {
  # compute engine properties
  compute-engine-properties = {
    ce-firewall-name          = "ce-instance-firewall"
    ce-firewall-allow-ports   = ["22", "80", "443"]
    ce-firewall-source-ranges = ["0.0.0.0/0"]
    ce-firewall-target-tags   = ["ce-instance"]

    ce-instance-name         = "ce-instance"
    ce-instance-machine-type = "e2-micro"
    ce-instance-zone         = "asia-south1-a"
    ce-instance-tags         = ["ce-instance"]

    ce-instance-boot-disk-image = "debian-cloud/debian-12"
    ce-instance-boot-disk-size  = 10
    ce-instance-boot-disk-type  = "pd-standard"

    ce-instance-assign-public-ip = true

    ce-instance-ssh-key-count    = 1
    ce-instance-ssh-username     = "admin"
    ce-instance-ssh-public-key   = "~/desktop/gcp/ssh-keys/ce-instance-ssh-key.pub"

    ce-instance-startup-script = "./gcp/linux-startup-script.sh"
  }
}
