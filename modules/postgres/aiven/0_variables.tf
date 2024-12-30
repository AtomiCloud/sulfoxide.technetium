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
  default = "do-sgp"
  type    = string
}

variable "pg_version" {
  default = 16
  type    = number
}

