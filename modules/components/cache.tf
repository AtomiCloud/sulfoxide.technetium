
module "caches" {
  source = "../../modules/redis/upstash"

  for_each = var.caches

  # region
  region = var.upstash_region

  # service tree
  landscape = var.landscape
  platform  = var.platform
  service   = var.service
  module    = each.value.name

  eviction = each.value.eviction

}

resource "infisical_secret" "cache_endpoints" {

  for_each = var.caches

  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_CACHE__${upper(each.value.name)}__ENDPOINTS__0"
  value        = "${module.caches[each.key].host}:${module.caches[each.key].port}"
}

resource "infisical_secret" "cache_passwords" {
  for_each = var.caches


  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_CACHE__${upper(each.value.name)}__PASSWORD"
  value        = module.caches[each.key].password
}