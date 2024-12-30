data "aiven_project" "this" {
  project = var.service
}

resource "aiven_pg" "this" {
  project      = data.aiven_project.this.project
  cloud_name   = var.region # Choose Singapore, or another region if Singapore is not supported in free tier
  plan         = "free-1-5gb"
  service_name = local.lpsm

  pg_user_config {
    pg_version = var.pg_version
  }
}