output "vpc-network-id" {
  value = google_compute_network.vpc-network.id
}

output "vpc-network-name" {
  value = google_compute_network.vpc-network.name
}

output "vpc-network-self-link" {
  value = google_compute_network.vpc-network.self_link
}

output "vpc-public-subnets" {
  value = google_compute_subnetwork.vpc-public-subnet[*].id
}

output "vpc-public-subnet-names" {
  value = google_compute_subnetwork.vpc-public-subnet[*].name
}

output "vpc-private-subnets" {
  value = google_compute_subnetwork.vpc-private-subnet[*].id
}

output "vpc-private-subnet-names" {
  value = google_compute_subnetwork.vpc-private-subnet[*].name
}
