output "log_group_name" {
  value = aws_cloudwatch_log_group.this.name
}

output "log_group_arn" {
  value = aws_cloudwatch_log_group.this.arn
}

output "alerts_topic_arn" {
  value = aws_sns_topic.alerts.arn
}
