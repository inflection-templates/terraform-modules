locals {
  # cloud monitoring properties
  cloud-monitoring-properties = {
    cm-logging-sink-count       = 0
    cm-logging-sink-name        = ["logging-sink"]
    cm-logging-sink-destination = ["storage.googleapis.com/logging-bucket"]
    cm-logging-sink-filter      = ["resource.type = gce_instance"]

    cm-notification-channel-count        = 0
    cm-notification-channel-display-name = ["email-notification"]
    cm-notification-channel-type         = ["email"]
    cm-notification-channel-labels = [
      {
        email_address = "admin@example.com"
      }
    ]

    cm-alert-policy-count                    = 0
    cm-alert-policy-display-name             = ["high-cpu-alert"]
    cm-alert-policy-combiner                 = ["OR"]
    cm-alert-policy-condition-display-name   = ["CPU utilization above 80%"]
    cm-alert-policy-condition-filter         = ["metric.type=\"compute.googleapis.com/instance/cpu/utilization\" AND resource.type=\"gce_instance\""]
    cm-alert-policy-condition-comparison     = ["COMPARISON_GT"]
    cm-alert-policy-condition-threshold-value = [0.8]
    cm-alert-policy-condition-duration       = ["60s"]
  }
}
