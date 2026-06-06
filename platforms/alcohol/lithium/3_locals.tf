locals {

  platform = local.platforms.alcohol
  service  = local.platforms.alcohol.services.lithium

  sos_project = "${local.platforms.sulfoxide.slug}-${local.platforms.sulfoxide.services.sos.slug}"
}
