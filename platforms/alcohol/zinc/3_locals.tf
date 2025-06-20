locals {

  platform = local.platforms.alcohol
  service  = local.platforms.alcohol.services.zinc

  sos_project = "${local.platforms.sulfoxide.slug}-${local.platforms.sulfoxide.services.sos.slug}"
}
