variable "org" {
  type = string
}

variable "platform" {
  type = string
}

variable "environment" {
  type = string
}

variable "owner" {
  type = string
}

variable "compliance" {
  type = string
}

variable "cost_center" {
  type = string
}

variable "extra_tags" {
  type    = map(string)
  default = {}
}
