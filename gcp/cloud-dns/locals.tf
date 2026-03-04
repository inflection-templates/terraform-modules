locals {
  # cloud dns properties
  cloud-dns-properties = {
    cdns-ssl-certificate-count   = 0
    cdns-ssl-certificate-name    = "ssl-certificate"
    cdns-ssl-certificate-domains = ["example.com", "dev.example.com"]

    cdns-managed-zone-count         = 0
    cdns-managed-zone-name          = ["dns-zone"]
    cdns-managed-zone-dns-name      = ["example.com."]
    cdns-managed-zone-description   = ["DNS zone for example.com"]
    cdns-managed-zone-visibility    = ["public"]
    cdns-managed-zone-force-destroy = false

    cdns-record-set-count   = 0
    cdns-record-set-name    = ["example.com."]
    cdns-record-set-type    = ["A"]
    cdns-record-set-ttl     = [300]
    cdns-record-set-rrdatas = [["1.2.3.4"]]
  }
}
