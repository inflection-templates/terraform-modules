resource "google_compute_backend_bucket" "cdn-backend-bucket" {
  name        = var.cloud-cdn-properties.cdn-backend-bucket-name
  bucket_name = var.cs-bucket-name
  enable_cdn  = var.cloud-cdn-properties.cdn-backend-bucket-enable-cdn

  cdn_policy {
    cache_mode        = var.cloud-cdn-properties.cdn-cache-mode
    default_ttl       = var.cloud-cdn-properties.cdn-default-ttl
    max_ttl           = var.cloud-cdn-properties.cdn-max-ttl
    client_ttl        = var.cloud-cdn-properties.cdn-client-ttl
    serve_while_stale = var.cloud-cdn-properties.cdn-serve-while-stale
  }
}

resource "google_compute_url_map" "cdn-url-map" {
  name            = var.cloud-cdn-properties.cdn-url-map-name
  default_service = google_compute_backend_bucket.cdn-backend-bucket.id
}

resource "google_compute_target_http_proxy" "cdn-http-proxy" {
  count = var.cloud-cdn-properties.cdn-https-proxy-count == 0 ? 1 : 0

  name    = var.cloud-cdn-properties.cdn-http-proxy-name
  url_map = google_compute_url_map.cdn-url-map.id
}

resource "google_compute_global_forwarding_rule" "cdn-http-forwarding-rule" {
  count = var.cloud-cdn-properties.cdn-https-proxy-count == 0 ? 1 : 0

  name       = var.cloud-cdn-properties.cdn-http-forwarding-rule-name
  target     = google_compute_target_http_proxy.cdn-http-proxy[count.index].id
  port_range = "80"
}

resource "google_compute_target_https_proxy" "cdn-https-proxy" {
  count = var.cloud-cdn-properties.cdn-https-proxy-count

  name             = var.cloud-cdn-properties.cdn-https-proxy-name
  url_map          = google_compute_url_map.cdn-url-map.id
  ssl_certificates = [var.ssl-certificate-id]
}

resource "google_compute_global_forwarding_rule" "cdn-https-forwarding-rule" {
  count = var.cloud-cdn-properties.cdn-https-proxy-count

  name       = var.cloud-cdn-properties.cdn-https-forwarding-rule-name
  target     = google_compute_target_https_proxy.cdn-https-proxy[count.index].id
  port_range = "443"
}
