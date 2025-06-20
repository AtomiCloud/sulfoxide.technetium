locals {

  platform = local.platforms.ester
  service  = local.platforms.ester.services.argon

  sos_project = "${local.platforms.sulfoxide.slug}-${local.platforms.sulfoxide.services.sos.slug}"
}
