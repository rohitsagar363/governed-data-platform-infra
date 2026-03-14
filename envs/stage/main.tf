module "platform" {
  source = "../dev"

  environment                       = "stage"
  log_retention_days                = 30
  error_threshold                   = 3
  noncurrent_version_retention_days = 180
  secret_arns                       = ["arn:aws:secretsmanager:us-east-1:111111111111:secret:stage/example"]
}
