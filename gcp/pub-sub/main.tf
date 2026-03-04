resource "google_pubsub_topic" "pubsub-topic" {
  name = var.pub-sub-properties.ps-topic-name

  message_retention_duration = var.pub-sub-properties.ps-topic-message-retention-duration
}

resource "google_pubsub_subscription" "pubsub-subscription" {
  count = var.pub-sub-properties.ps-subscription-count

  name  = var.pub-sub-properties.ps-subscription-name[count.index]
  topic = google_pubsub_topic.pubsub-topic.id

  ack_deadline_seconds       = var.pub-sub-properties.ps-subscription-ack-deadline-seconds
  message_retention_duration = var.pub-sub-properties.ps-subscription-message-retention-duration
  retain_acked_messages      = var.pub-sub-properties.ps-subscription-retain-acked-messages

  dynamic "push_config" {
    for_each = var.pub-sub-properties.ps-subscription-push-endpoint[count.index] != "" ? [1] : []
    content {
      push_endpoint = var.pub-sub-properties.ps-subscription-push-endpoint[count.index]
    }
  }

  depends_on = [
    google_pubsub_topic.pubsub-topic
  ]
}

resource "google_cloud_scheduler_job" "scheduler-job" {
  count = var.pub-sub-properties.ps-scheduler-job-count

  name        = var.pub-sub-properties.ps-scheduler-job-name[count.index]
  description = var.pub-sub-properties.ps-scheduler-job-description[count.index]
  schedule    = var.pub-sub-properties.ps-scheduler-job-schedule[count.index]
  time_zone   = var.pub-sub-properties.ps-scheduler-job-time-zone[count.index]

  pubsub_target {
    topic_name = google_pubsub_topic.pubsub-topic.id
    data       = base64encode(var.pub-sub-properties.ps-scheduler-job-data[count.index])
  }

  depends_on = [
    google_pubsub_topic.pubsub-topic
  ]
}
