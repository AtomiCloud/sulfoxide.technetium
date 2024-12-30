module "secret_of_secrets" {
  source = "../../../modules/secrets/infisical"

  landscapes = {
    (local.landscapes.absol.slug)  = local.landscapes.absol.name
    (local.landscapes.pinsir.slug) = local.landscapes.pinsir.name
    (local.landscapes.lapras.slug) = local.landscapes.lapras.name
    (local.landscapes.tauros.slug) = local.landscapes.tauros.name

    (local.landscapes.pichu.slug)   = local.landscapes.pichu.name
    (local.landscapes.pikachu.slug) = local.landscapes.pikachu.name
    (local.landscapes.raichu.slug)  = local.landscapes.raichu.name
  }

  platform = local.platform.slug
  service  = local.service.slug

  description = local.service.description
  sos_project = local.sos_project

  store_service_token = true


  infisical_org_id = local.infisical_org_id
}

