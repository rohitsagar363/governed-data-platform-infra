terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = module.context.common_tags
  }
}

module "context" {
  source      = "../../modules/context"
  org         = var.org
  platform    = var.platform
  environment = var.environment
  owner       = var.owner
  compliance  = var.compliance
  cost_center = var.cost_center
  extra_tags  = var.extra_tags
}

module "lake" {
  source                            = "../../modules/data_lake_bucket"
  bucket_name                       = "${module.context.base_name}-lake"
  noncurrent_version_retention_days = var.noncurrent_version_retention_days
  tags                              = module.context.common_tags
}

module "observability" {
  source             = "../../modules/observability"
  log_group_name     = "/aws/data-platform/${module.context.base_name}"
  topic_name         = "${module.context.base_name}-alerts"
  alarm_name         = "${module.context.base_name}-etl-errors"
  metric_namespace   = "GovernedDataPlatform"
  metric_dimensions  = { Environment = var.environment }
  log_retention_days = var.log_retention_days
  error_threshold    = var.error_threshold
  tags               = module.context.common_tags
}

module "etl_service_role" {
  source             = "../../modules/etl_service_role"
  role_name          = "${module.context.base_name}-etl"
  service_principals = ["glue.amazonaws.com", "ecs-tasks.amazonaws.com"]
  bucket_arn         = module.lake.bucket_arn
  log_group_arn      = module.observability.log_group_arn
  secret_arns        = var.secret_arns
  tags               = module.context.common_tags
}
