output "cm-logging-sink-writer-identity" {
  description = "cloud monitoring logging sink writer identity"
  value       = google_logging_project_sink.logging-sink[*].writer_identity
}

output "cm-notification-channel-id" {
  description = "cloud monitoring notification channel id"
  value       = google_monitoring_notification_channel.notification-channel[*].id
}

output "cm-alert-policy-id" {
  description = "cloud monitoring alert policy id"
  value       = google_monitoring_alert_policy.alert-policy[*].id
}
