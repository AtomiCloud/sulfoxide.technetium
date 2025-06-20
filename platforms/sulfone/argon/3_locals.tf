locals {

  platform = local.platforms.sulfone
  service  = local.platforms.sulfone.services.argon

  sos_project = "${local.platforms.sulfoxide.slug}-${local.platforms.sulfoxide.services.sos.slug}"
}
