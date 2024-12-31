resource "neon_project" "this" {
  name                      = "${local.platform.slug}-${local.service.slug}"
  region_id                 = local.regions.neon
  pg_version                = "16"
  history_retention_seconds = 86400 * 7

  org_id = local.neon_org_id
}