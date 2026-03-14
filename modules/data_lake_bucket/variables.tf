variable "bucket_name" {
  type = string
}

variable "noncurrent_version_retention_days" {
  type = number
}

variable "tags" {
  type = map(string)
}
