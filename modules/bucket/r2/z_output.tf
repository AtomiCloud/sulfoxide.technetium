output "name" {
  value = cloudflare_r2_bucket.this.name
}

output "id" {
  value = cloudflare_r2_bucket.this.id
}

output "access_key" {
  value       = cloudflare_api_token.token.id
  description = "Bucket Access Key"
}


output "access_secret" {
  value       = sha256(cloudflare_api_token.token.value)
  sensitive   = true
  description = "Bucket Access Secret"
}

output "read_endpoint" {
  value = "${var.account_id}.r2.cloudflarestorage.com"
}

output "write_endpoint" {
  value = "${var.account_id}.r2.cloudflarestorage.com"
}