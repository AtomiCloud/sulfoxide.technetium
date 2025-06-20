terraform {

  required_version = ">= 1.9"

  backend "pg" {
    # conn_str    = var.tofu_backend
    schema_name = "l2-${local.platform.slug}-${local.service.slug}"
  }

  required_providers {
    infisical = {
      source  = "Infisical/infisical"
      version = "~> 0"
    }
  }
}
