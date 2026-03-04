locals {
  # load balancer properties
  load-balancer-properties = {
    lb-global-address-name = "lb-global-address"

    lb-health-check-name         = "lb-health-check"
    lb-health-check-interval-sec = 10
    lb-health-check-timeout-sec  = 5
    lb-health-check-port         = 80
    lb-health-check-request-path = "/"

    lb-backend-service-name                   = "lb-backend-service"
    lb-backend-service-protocol               = "HTTP"
    lb-backend-service-port-name              = "http"
    lb-backend-service-load-balancing-scheme   = "EXTERNAL"
    lb-backend-service-timeout-sec            = 30

    lb-url-map-name    = "lb-url-map"
    lb-http-proxy-name = "lb-http-proxy"

    lb-http-forwarding-rule-name = "lb-http-forwarding-rule"

    lb-https-proxy-count            = 0
    lb-https-proxy-name             = "lb-https-proxy"
    lb-https-proxy-ssl-certificates = [] # [google_compute_managed_ssl_certificate.ssl-certificate.id]

    lb-https-forwarding-rule-name = "lb-https-forwarding-rule"

    lb-http-redirect-url-map-name          = "lb-http-redirect-url-map"
    lb-http-redirect-proxy-name            = "lb-http-redirect-proxy"
    lb-http-redirect-forwarding-rule-name  = "lb-http-redirect-forwarding-rule"
  }
}
