module "postgres" {

  source = "../../postgres/neon"


  landscape = var.landscape
  platform  = var.platform
  service   = var.service
  module    = var.module

  region = var.region

  min_cpu = var.min_cpu
  max_cpu = var.max_cpu
  history_retention_seconds = var.history_retention_seconds

  pg_version = var.pg_version
  suspend = var.suspend

}