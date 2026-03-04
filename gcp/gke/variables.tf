variable "gke-properties" {
  description = "gke properties"
  type        = any
}

variable "vpc-network-id" {
  description = "vpc network id"
  type        = string
}

variable "vpc-public-subnets" {
  description = "vpc public subnets"
  type        = list(any)
}
