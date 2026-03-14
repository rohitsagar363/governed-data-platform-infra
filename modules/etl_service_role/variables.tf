variable "role_name" {
  type = string
}

variable "service_principals" {
  type = list(string)
}

variable "bucket_arn" {
  type = string
}

variable "log_group_arn" {
  type = string
}

variable "secret_arns" {
  type = list(string)
}

variable "tags" {
  type = map(string)
}
