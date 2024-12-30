output "host" {
  value = neon_endpoint.this.host
}

output "username" {
  value = neon_role.this.name
}

output "password" {
  value = neon_role.this.password
}

output "database" {
  value = neon_database.this.name
}

output "port" {
  value = 5432
}