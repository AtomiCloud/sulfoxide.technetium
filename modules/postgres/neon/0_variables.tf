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

variable "project_id" {
  type        = string
  description = "Neon Project ID"
}

variable "suspend" {
  type    = number
  default = 300
}