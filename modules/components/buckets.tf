module "buckets" {
  source = "../../modules/bucket/r2"

  for_each = var.buckets

  # region
  region = var.r2_region

  # service tree
  landscape = var.landscape
  platform  = var.platform
  service   = var.service
  module    = each.value.name

  account_id = var.cf_account_id
}

resource "infisical_secret" "bucket_access_keys" {

  for_each = var.buckets


  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_BLOCKSTORAGE__${upper(each.value.name)}__ACCESSKEY"
  value        = module.buckets[each.key].access_key
}

resource "infisical_secret" "bucket_buckets" {

  for_each = var.buckets


  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_BLOCKSTORAGE__${upper(each.value.name)}__BUCKET"
  value        = module.buckets[each.key].name
}

resource "infisical_secret" "bucket_secret_keys" {

  for_each = var.buckets

  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_BLOCKSTORAGE__${upper(each.value.name)}__SECRETKEY"
  value        = module.buckets[each.key].access_secret
}

resource "infisical_secret" "bucket_read_endpoints" {

  for_each = var.buckets

  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_BLOCKSTORAGE__${upper(each.value.name)}__READ__HOST"
  value        = module.buckets[each.key].read_endpoint
}

resource "infisical_secret" "bucket_write_endpoints" {

  for_each = var.buckets

  workspace_id = data.infisical_projects.this.id
  env_slug     = var.landscape
  folder_path  = "/"
  name         = "${var.prefix}_BLOCKSTORAGE__${upper(each.value.name)}__WRITE__HOST"
  value        = module.buckets[each.key].write_endpoint
}

