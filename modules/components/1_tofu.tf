terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = ">= 4"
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
