locals {
  # vpc-network-id = module.vpc-network.vpc-network-id

  # cloud sql properties
  cloud-sql-properties = {
    csql-private-network-count = 0
    csql-private-ip-name       = "cloud-sql-private-ip"

    csql-instance-count               = 1
    csql-instance-name                = ["cloud-sql-instance"]
    csql-instance-database-version    = ["MYSQL_8_0"] # MYSQL_8_0, POSTGRES_17
    csql-instance-region              = "asia-south1"
    csql-instance-deletion-protection = [false]

    csql-instance-tier              = ["db-f1-micro"]
    csql-instance-edition           = ["ENTERPRISE"]
    csql-instance-availability-type = ["ZONAL"] # ZONAL, REGIONAL
    csql-instance-disk-size         = [20]
    csql-instance-disk-type         = ["PD_SSD"]

    csql-instance-ipv4-enabled = [true]
    csql-instance-authorized-networks = [
      {
        name = "allow-all"
        cidr = "0.0.0.0/0"
      }
    ]

    csql-instance-backup-enabled            = [false]
    csql-instance-backup-binary-log-enabled = [false]

    csql-database-name = ["db"]
    csql-user-name     = [""]
    csql-user-password = [""]
  }
}
