locals {
  # vpc network properties
  vpc-network-properties = {
    vpc-network-name                    = "vpc-network"
    vpc-network-auto-create-subnetworks = false
    vpc-network-routing-mode            = "REGIONAL"

    vpc-public-subnet-count                   = 1
    vpc-public-subnet-name                    = "vpc-public-subnet"
    vpc-public-subnet-cidr-ranges             = ["10.0.1.0/24", "10.0.2.0/24"]
    vpc-public-subnet-regions                 = ["asia-south1", "asia-south1"]
    vpc-public-subnet-private-ip-google-access = false

    vpc-private-subnet-count       = 0
    vpc-private-subnet-name        = "vpc-private-subnet"
    vpc-private-subnet-cidr-ranges = ["10.0.101.0/24", "10.0.102.0/24"]
    vpc-private-subnet-regions     = ["asia-south1", "asia-south1"]

    vpc-router-count  = 0
    vpc-router-name   = "vpc-router"
    vpc-router-region = "asia-south1"

    vpc-nat-name                       = "vpc-nat"
    vpc-nat-ip-allocate-option         = "AUTO_ONLY"
    vpc-nat-source-subnetwork-ip-ranges = "ALL_SUBNETWORKS_ALL_IP_RANGES"

    vpc-firewall-ingress-count         = 3
    vpc-firewall-ingress-name          = ["allow-ssh", "allow-http", "allow-https"]
    vpc-firewall-ingress-protocol      = ["tcp", "tcp", "tcp"]
    vpc-firewall-ingress-ports         = [["22"], ["80"], ["443"]]
    vpc-firewall-ingress-source-ranges = [["0.0.0.0/0"], ["0.0.0.0/0"], ["0.0.0.0/0"]]
  }
}
