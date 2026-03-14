output "lake_bucket_arn" {
  value = module.lake.bucket_arn
}

output "etl_role_arn" {
  value = module.etl_service_role.role_arn
}

output "alerts_topic_arn" {
  value = module.observability.alerts_topic_arn
}
