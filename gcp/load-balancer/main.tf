resource "google_compute_global_address" "lb-global-address" {
  name = var.load-balancer-properties.lb-global-address-name
}

resource "google_compute_health_check" "lb-health-check" {
  name               = var.load-balancer-properties.lb-health-check-name
  check_interval_sec = var.load-balancer-properties.lb-health-check-interval-sec
  timeout_sec        = var.load-balancer-properties.lb-health-check-timeout-sec

  http_health_check {
    port         = var.load-balancer-properties.lb-health-check-port
    request_path = var.load-balancer-properties.lb-health-check-request-path
  }
}

resource "google_compute_backend_service" "lb-backend-service" {
  name                  = var.load-balancer-properties.lb-backend-service-name
  protocol              = var.load-balancer-properties.lb-backend-service-protocol
  port_name             = var.load-balancer-properties.lb-backend-service-port-name
  load_balancing_scheme = var.load-balancer-properties.lb-backend-service-load-balancing-scheme
  timeout_sec           = var.load-balancer-properties.lb-backend-service-timeout-sec

  health_checks = [
    google_compute_health_check.lb-health-check.id
  ]
}

resource "google_compute_url_map" "lb-url-map" {
  name            = var.load-balancer-properties.lb-url-map-name
  default_service = google_compute_backend_service.lb-backend-service.id
}

resource "google_compute_target_http_proxy" "lb-http-proxy" {
  count = var.load-balancer-properties.lb-https-proxy-count == 0 ? 1 : 0

  name    = var.load-balancer-properties.lb-http-proxy-name
  url_map = google_compute_url_map.lb-url-map.id
}

resource "google_compute_global_forwarding_rule" "lb-http-forwarding-rule" {
  count = var.load-balancer-properties.lb-https-proxy-count == 0 ? 1 : 0

  name                  = var.load-balancer-properties.lb-http-forwarding-rule-name
  target                = google_compute_target_http_proxy.lb-http-proxy[count.index].id
  port_range            = "80"
  ip_address            = google_compute_global_address.lb-global-address.id
  load_balancing_scheme = var.load-balancer-properties.lb-backend-service-load-balancing-scheme
}

resource "google_compute_target_https_proxy" "lb-https-proxy" {
  count = var.load-balancer-properties.lb-https-proxy-count

  name             = var.load-balancer-properties.lb-https-proxy-name
  url_map          = google_compute_url_map.lb-url-map.id
  ssl_certificates = var.load-balancer-properties.lb-https-proxy-ssl-certificates
}

resource "google_compute_global_forwarding_rule" "lb-https-forwarding-rule" {
  count = var.load-balancer-properties.lb-https-proxy-count

  name                  = var.load-balancer-properties.lb-https-forwarding-rule-name
  target                = google_compute_target_https_proxy.lb-https-proxy[count.index].id
  port_range            = "443"
  ip_address            = google_compute_global_address.lb-global-address.id
  load_balancing_scheme = var.load-balancer-properties.lb-backend-service-load-balancing-scheme
}

resource "google_compute_url_map" "lb-http-redirect-url-map" {
  count = var.load-balancer-properties.lb-https-proxy-count

  name = var.load-balancer-properties.lb-http-redirect-url-map-name

  default_url_redirect {
    https_redirect         = true
    redirect_response_code = "MOVED_PERMANENTLY_DEFAULT"
    strip_query            = false
  }
}

resource "google_compute_target_http_proxy" "lb-http-redirect-proxy" {
  count = var.load-balancer-properties.lb-https-proxy-count

  name    = var.load-balancer-properties.lb-http-redirect-proxy-name
  url_map = google_compute_url_map.lb-http-redirect-url-map[count.index].id
}

resource "google_compute_global_forwarding_rule" "lb-http-redirect-forwarding-rule" {
  count = var.load-balancer-properties.lb-https-proxy-count

  name                  = var.load-balancer-properties.lb-http-redirect-forwarding-rule-name
  target                = google_compute_target_http_proxy.lb-http-redirect-proxy[count.index].id
  port_range            = "80"
  ip_address            = google_compute_global_address.lb-global-address.id
  load_balancing_scheme = var.load-balancer-properties.lb-backend-service-load-balancing-scheme
}
