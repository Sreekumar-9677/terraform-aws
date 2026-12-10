output "sns_topic_arn" {
  description = "Alerts topic ARN."
  value       = aws_sns_topic.alerts.arn
}
