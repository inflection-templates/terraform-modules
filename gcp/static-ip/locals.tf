locals {
  # static ip properties
  static-ip-properties = {
    static-ip-name         = "static-ip"
    static-ip-region       = "asia-south1"
    static-ip-address-type = "EXTERNAL" # EXTERNAL, INTERNAL
    static-ip-network-tier = "PREMIUM"  # PREMIUM, STANDARD
  }
}
