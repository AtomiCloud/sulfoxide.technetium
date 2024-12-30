variable "landscape" {
  type = string
}

variable "platform" {
  type = string
}

variable "service" {
  type = string
}

variable "module" {
  type = string
}

variable "region" {
  default = "aws-ap-southeast-1"
  type    = string
}

variable "min_cpu" {
  type    = number
  default = 0.25
}

variable "max_cpu" {
  type    = number
  default = 1
}

variable "history_retention_seconds" {
  type    = number
  default = 86400
}

variable "pg_version" {
  default = 16
  type    = number
}

variable "suspend" {
  type    = bool
  default = false
}