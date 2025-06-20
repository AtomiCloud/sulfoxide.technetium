module "databases" {
  source = "../../modules/postgres/neon"

  for_each = var.databases

  # service tree
  landscape = var.landscape
  platform  = var.platform
  service   = var.service
  module    = each.value.name

  # cloud
  project_id = var.neon_project_id
  region     = var.neon_region

  # database specific
  min_cpu = each.value.min_cpu
  max_cpu = each.value.max_cpu
  suspend = each.value.suspend
}

resource "infisical_secret" "db_databases" {

  for_each = var.databases


  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_DATABASE__${upper(each.value.name)}__DATABASE"
  value        = module.databases[each.key].database
}

resource "infisical_secret" "db_hosts" {

  for_each = var.databases


  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_DATABASE__${upper(each.value.name)}__HOST"
  value        = module.databases[each.key].host
}

resource "infisical_secret" "db_passwords" {

  for_each = var.databases


  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_DATABASE__${upper(each.value.name)}__PASSWORD"
  value        = module.databases[each.key].password
}

resource "infisical_secret" "db_users" {

  for_each = var.databases


  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_DATABASE__${upper(each.value.name)}__USER"
  value        = module.databases[each.key].username
}

