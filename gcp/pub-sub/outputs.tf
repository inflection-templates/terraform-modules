output "ps-topic-id" {
  description = "pub sub topic id"
  value       = google_pubsub_topic.pubsub-topic.id
}

output "ps-topic-name" {
  description = "pub sub topic name"
  value       = google_pubsub_topic.pubsub-topic.name
}

output "ps-subscription-id" {
  description = "pub sub subscription id"
  value       = google_pubsub_subscription.pubsub-subscription[*].id
}
