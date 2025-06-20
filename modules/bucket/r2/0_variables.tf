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
  default     = "apac"
  type        = string
  description = "The region to deploy the R2 bucket in"
}

# cloudflare specific
variable "account_id" {
  type        = string
  description = "Cloudflare account ID"
}