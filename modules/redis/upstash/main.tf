resource "upstash_redis_database" "this" {
  database_name  = local.reverse-lpsm-fqdn
  region         = "global"
  primary_region = var.region
  eviction       = var.eviction
  tls            = true
}