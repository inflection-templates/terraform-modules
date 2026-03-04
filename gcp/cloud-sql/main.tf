resource "google_compute_global_address" "cloud-sql-private-ip" {
  count = var.cloud-sql-properties.csql-private-network-count

  name          = var.cloud-sql-properties.csql-private-ip-name
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = 16
  network       = var.vpc-network-id
}

resource "google_service_networking_connection" "cloud-sql-private-vpc-connection" {
  count = var.cloud-sql-properties.csql-private-network-count

  network                 = var.vpc-network-id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.cloud-sql-private-ip[count.index].name]
}

resource "google_sql_database_instance" "cloud-sql-instance" {
  count = var.cloud-sql-properties.csql-instance-count

  name                = var.cloud-sql-properties.csql-instance-name[count.index]
  database_version    = var.cloud-sql-properties.csql-instance-database-version[count.index]
  region              = var.cloud-sql-properties.csql-instance-region
  deletion_protection = var.cloud-sql-properties.csql-instance-deletion-protection[count.index]

  settings {
    tier              = var.cloud-sql-properties.csql-instance-tier[count.index]
    edition           = var.cloud-sql-properties.csql-instance-edition[count.index]
    availability_type = var.cloud-sql-properties.csql-instance-availability-type[count.index]
    disk_size         = var.cloud-sql-properties.csql-instance-disk-size[count.index]
    disk_type         = var.cloud-sql-properties.csql-instance-disk-type[count.index]

    ip_configuration {
      ipv4_enabled    = var.cloud-sql-properties.csql-instance-ipv4-enabled[count.index]
      private_network = var.cloud-sql-properties.csql-private-network-count == 1 ? var.vpc-network-id : null

      dynamic "authorized_networks" {
        for_each = var.cloud-sql-properties.csql-instance-authorized-networks
        content {
          name  = authorized_networks.value.name
          value = authorized_networks.value.cidr
        }
      }
    }

    backup_configuration {
      enabled            = var.cloud-sql-properties.csql-instance-backup-enabled[count.index]
      binary_log_enabled = var.cloud-sql-properties.csql-instance-database-version[count.index] == "MYSQL_8_0" ? var.cloud-sql-properties.csql-instance-backup-binary-log-enabled[count.index] : false
    }
  }

  depends_on = [
    google_service_networking_connection.cloud-sql-private-vpc-connection
  ]
}

resource "google_sql_database" "cloud-sql-database" {
  count = var.cloud-sql-properties.csql-instance-count

  name     = var.cloud-sql-properties.csql-database-name[count.index]
  instance = google_sql_database_instance.cloud-sql-instance[count.index].name
}

resource "google_sql_user" "cloud-sql-user" {
  count = var.cloud-sql-properties.csql-instance-count

  name     = var.cloud-sql-properties.csql-user-name[count.index]
  instance = google_sql_database_instance.cloud-sql-instance[count.index].name
  password = var.cloud-sql-properties.csql-user-password[count.index]
}
