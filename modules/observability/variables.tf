variable "log_group_name" {
  type = string
}

variable "topic_name" {
  type = string
}

variable "alarm_name" {
  type = string
}

variable "metric_namespace" {
  type = string
}

variable "metric_dimensions" {
  type    = map(string)
  default = {}
}

variable "log_retention_days" {
  type = number
}

variable "error_threshold" {
  type = number
}

variable "tags" {
  type = map(string)
}
