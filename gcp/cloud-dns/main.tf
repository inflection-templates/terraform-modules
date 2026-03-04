resource "google_compute_managed_ssl_certificate" "ssl-certificate" {
  count = var.cloud-dns-properties.cdns-ssl-certificate-count

  name = var.cloud-dns-properties.cdns-ssl-certificate-name

  managed {
    domains = var.cloud-dns-properties.cdns-ssl-certificate-domains
  }
}

resource "google_dns_managed_zone" "dns-managed-zone" {
  count = var.cloud-dns-properties.cdns-managed-zone-count

  name          = var.cloud-dns-properties.cdns-managed-zone-name[count.index]
  dns_name      = var.cloud-dns-properties.cdns-managed-zone-dns-name[count.index]
  description   = var.cloud-dns-properties.cdns-managed-zone-description[count.index]
  visibility    = var.cloud-dns-properties.cdns-managed-zone-visibility[count.index]
  force_destroy = var.cloud-dns-properties.cdns-managed-zone-force-destroy
}

resource "google_dns_record_set" "dns-record-set" {
  count = var.cloud-dns-properties.cdns-record-set-count

  name         = var.cloud-dns-properties.cdns-record-set-name[count.index]
  managed_zone = google_dns_managed_zone.dns-managed-zone[0].name
  type         = var.cloud-dns-properties.cdns-record-set-type[count.index]
  ttl          = var.cloud-dns-properties.cdns-record-set-ttl[count.index]
  rrdatas      = var.cloud-dns-properties.cdns-record-set-rrdatas[count.index]

  depends_on = [
    google_dns_managed_zone.dns-managed-zone
  ]
}
