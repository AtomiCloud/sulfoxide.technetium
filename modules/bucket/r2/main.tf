resource "cloudflare_r2_bucket" "this" {
  account_id = var.account_id
  name       = local.reverse-lpsm
  location   = var.region
}

data "cloudflare_api_token_permission_groups" "this" {}

locals {
  bucket_resource_key = "com.cloudflare.edge.r2.bucket.${var.account_id}_default_${cloudflare_r2_bucket.this.name}"
}

resource "cloudflare_api_token" "token" {
  name = "${cloudflare_r2_bucket.this.name}-green"
  policy {
    permission_groups = [
      data.cloudflare_api_token_permission_groups.this.r2["Workers R2 Storage Bucket Item Read"],
      data.cloudflare_api_token_permission_groups.this.r2["Workers R2 Storage Bucket Item Write"],
    ]
    resources = {
      (local.bucket_resource_key) = "*"
    }
  }
}