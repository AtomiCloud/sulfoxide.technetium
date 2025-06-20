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
  default     = "ap-southeast-1"
  type        = string
  description = "The region to deploy the database in"
}

variable "eviction" {
  type        = bool
  description = "Evict keys when the database reaches the max size"
}