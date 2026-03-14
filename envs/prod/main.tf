module "platform" {
  source = "../dev"

  environment                       = "prod"
  log_retention_days                = 90
  error_threshold                   = 1
  noncurrent_version_retention_days = 365
  secret_arns                       = ["arn:aws:secretsmanager:us-east-1:111111111111:secret:prod/example"]
}
