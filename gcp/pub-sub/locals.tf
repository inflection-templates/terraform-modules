locals {
  # pub sub properties
  pub-sub-properties = {
    ps-topic-name                       = "pubsub-topic"
    ps-topic-message-retention-duration = "86400s"

    ps-subscription-count                      = 1
    ps-subscription-name                       = ["pubsub-subscription"]
    ps-subscription-ack-deadline-seconds       = 20
    ps-subscription-message-retention-duration = "604800s"
    ps-subscription-retain-acked-messages      = false
    ps-subscription-push-endpoint              = [""] # https://example.com/push, Cloud Function URL, Cloud Run URL

    ps-scheduler-job-count       = 0
    ps-scheduler-job-name        = ["morning-scheduler-job", "night-scheduler-job"]
    ps-scheduler-job-description = ["Morning scheduler job", "Night scheduler job"]
    ps-scheduler-job-schedule    = ["0 8 * * *", "0 23 * * *"]
    ps-scheduler-job-time-zone   = ["Asia/Kolkata", "Asia/Kolkata"]
    ps-scheduler-job-data        = ["{\"action\": \"start\"}", "{\"action\": \"stop\"}"]
  }
}
