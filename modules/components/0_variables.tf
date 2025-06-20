# service tree
variable "landscape" {
  type = string
}

variable "platform" {
  type = string
}

variable "service" {
  type = string
}


# cloud specific
variable "r2_region" {
  default     = "apac"
  type        = string
  description = "Buckets region"
}

variable "neon_region" {
  default     = "aws-ap-southeast-1"
  type        = string
  description = "Databases region"
}

variable "upstash_region" {
  default     = "ap-southeast-1"
  type        = string
  description = "Caches region"
}

variable "cf_account_id" {
  type        = string
  description = "Cloudflare account ID"
}

variable "neon_project_id" {
  type        = string
  description = "Neon Project ID"
}

# general
variable "prefix" {
  type        = string
  description = "Prefix for all secrets"
  default     = "ATOMI"
}

# database

variable "databases" {
  type = map(object({
    name    = string
    suspend = number
    min_cpu = number
    max_cpu = number
  }))
}

# cache
variable "caches" {
  type = map(object({
    name     = string
    eviction = bool
  }))
}

# buckets
variable "buckets" {
  type = map(object({
    name = string
  }))
}