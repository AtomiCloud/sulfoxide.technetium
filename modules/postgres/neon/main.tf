resource "neon_project" "this" {
  name       = var.service
  region_id  = var.region
  pg_version = var.pg_version
  history_retention_seconds = var.history_retention_seconds
}

resource "neon_endpoint" "this" {
  project_id = neon_project.this.id
  branch_id  = neon_branch.this.id

  autoscaling_limit_min_cu = var.min_cpu
  autoscaling_limit_max_cu = var.max_cpu
  suspend_timeout_seconds = var.suspend
}

resource "neon_branch" "this" {
  project_id = neon_project.this.id
  parent_id  = neon_project.this.default_branch_id
  name       = var.landscape


  lifecycle {
    ignore_changes = [
      parent_id,
    ]
  }
}

resource "neon_role" "this" {
  project_id = neon_project.this.id
  branch_id  = neon_branch.this.id
  name       = "admin"
}

resource "neon_database" "this" {
  project_id = neon_project.this.id
  branch_id  = neon_branch.this.id
  owner_name = neon_role.this.name
  name       = var.module
}