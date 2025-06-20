locals {

  platform = local.platforms.nitroso
  service  = local.platforms.nitroso.services.helium

  sos_project = "${local.platforms.sulfoxide.slug}-${local.platforms.sulfoxide.services.sos.slug}"
}
