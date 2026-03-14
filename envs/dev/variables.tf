variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "org" {
  type    = string
  default = "rsk"
}

variable "platform" {
  type    = string
  default = "governed-data-platform"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "owner" {
  type    = string
  default = "rohithsagar"
}

variable "compliance" {
  type    = string
  default = "hipaa-gxp"
}

variable "cost_center" {
  type    = string
  default = "portfolio"
}

variable "extra_tags" {
  type    = map(string)
  default = { Repo = "governed-data-platform-infra" }
}

variable "noncurrent_version_retention_days" {
  type    = number
  default = 90
}

variable "log_retention_days" {
  type    = number
  default = 14
}

variable "error_threshold" {
  type    = number
  default = 5
}

variable "secret_arns" {
  type    = list(string)
  default = ["arn:aws:secretsmanager:us-east-1:111111111111:secret:dev/example"]
}
