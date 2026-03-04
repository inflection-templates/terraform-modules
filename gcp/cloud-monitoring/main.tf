resource "google_logging_project_sink" "logging-sink" {
  count = var.cloud-monitoring-properties.cm-logging-sink-count

  name                   = var.cloud-monitoring-properties.cm-logging-sink-name[count.index]
  destination            = var.cloud-monitoring-properties.cm-logging-sink-destination[count.index]
  filter                 = var.cloud-monitoring-properties.cm-logging-sink-filter[count.index]
  unique_writer_identity = true
}

resource "google_monitoring_notification_channel" "notification-channel" {
  count = var.cloud-monitoring-properties.cm-notification-channel-count

  display_name = var.cloud-monitoring-properties.cm-notification-channel-display-name[count.index]
  type         = var.cloud-monitoring-properties.cm-notification-channel-type[count.index]

  labels = var.cloud-monitoring-properties.cm-notification-channel-labels[count.index]
}

resource "google_monitoring_alert_policy" "alert-policy" {
  count = var.cloud-monitoring-properties.cm-alert-policy-count

  display_name = var.cloud-monitoring-properties.cm-alert-policy-display-name[count.index]
  combiner     = var.cloud-monitoring-properties.cm-alert-policy-combiner[count.index]

  conditions {
    display_name = var.cloud-monitoring-properties.cm-alert-policy-condition-display-name[count.index]

    condition_threshold {
      filter          = var.cloud-monitoring-properties.cm-alert-policy-condition-filter[count.index]
      comparison      = var.cloud-monitoring-properties.cm-alert-policy-condition-comparison[count.index]
      threshold_value = var.cloud-monitoring-properties.cm-alert-policy-condition-threshold-value[count.index]
      duration        = var.cloud-monitoring-properties.cm-alert-policy-condition-duration[count.index]
    }
  }

  notification_channels = var.cloud-monitoring-properties.cm-alert-policy-count > 0 && var.cloud-monitoring-properties.cm-notification-channel-count > 0 ? [google_monitoring_notification_channel.notification-channel[0].id] : []
}
