module "secret_of_secrets" {
  source = "../../../modules/secrets/infisical"

  landscapes = {
    (local.landscapes.raichu.slug) = local.landscapes.raichu.name
  }
  platform = local.platform.slug
  service  = local.service.slug

  description = local.service.description
  sos_project = local.sos_project

  store_service_token = true

  infisical_org_id = local.infisical_org_id
}

