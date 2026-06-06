terraform {

  required_version = ">= 1.9"

  backend "pg" {
    # conn_str    = var.tofu_backend
    schema_name = "l2-${local.platform.slug}-${local.service.slug}"
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = ">= 4.0, < 5.0"
    }
    neon = {
      source  = "kislerdm/neon"
      version = ">= 0.6.0"
    }
    upstash = {
      source  = "upstash/upstash"
      version = ">= 1.5.3"
    }
    infisical = {
      source  = "Infisical/infisical"
      version = "~> 0"
    }
  }
}
