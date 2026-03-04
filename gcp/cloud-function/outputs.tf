output "cf-function-uri" {
  description = "cloud function uri"
  value       = google_cloudfunctions2_function.cloud-function[*].url
}

output "cf-function-name" {
  description = "cloud function name"
  value       = google_cloudfunctions2_function.cloud-function[*].name
}
