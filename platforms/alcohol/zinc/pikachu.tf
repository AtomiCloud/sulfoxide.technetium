module "pikachu_components" {
  depends_on = [module.secret_of_secrets]
  source     = "../../../modules/components"

  # service tree
  landscape = local.landscapes.pikachu.slug
  platform  = local.platform.slug
  service   = local.service.slug

  # cloud specific
  r2_region       = local.regions.cloudflare
  neon_region     = local.regions.neon
  upstash_region  = local.regions.upstash
  cf_account_id   = local.cloudflare.account_id
  neon_project_id = neon_project.this.id

  # general
  prefix = "ATOMI"

  buckets = {
    main = {
      name = "main"
    }
  }
  caches = {
    main = {
      name     = "main"
      eviction = true
    }
  }
  databases = {
    main = {
      name = "main"

      suspend = 300
      min_cpu = 0.25
      max_cpu = 2
    }
  }
}