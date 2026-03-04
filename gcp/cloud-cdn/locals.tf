locals {
  # cs-bucket-name      = module.cloud-storage.cs-bucket-name
  # ssl-certificate-id  = module.cloud-dns.ssl-certificate-id

  # cloud cdn properties
  cloud-cdn-properties = {
    cdn-backend-bucket-name       = "cdn-backend-bucket"
    cdn-backend-bucket-enable-cdn = true

    cdn-cache-mode        = "CACHE_ALL_STATIC"
    cdn-default-ttl       = 3600
    cdn-max-ttl           = 86400
    cdn-client-ttl        = 3600
    cdn-serve-while-stale = 86400

    cdn-url-map-name    = "cdn-url-map"
    cdn-http-proxy-name = "cdn-http-proxy"

    cdn-http-forwarding-rule-name = "cdn-http-forwarding-rule"

    cdn-https-proxy-count          = 0
    cdn-https-proxy-name           = "cdn-https-proxy"
    cdn-https-forwarding-rule-name = "cdn-https-forwarding-rule"
  }
}
