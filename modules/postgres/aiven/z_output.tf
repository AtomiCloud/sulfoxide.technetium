output "host" {
  value = aiven_pg.this.service_host
}

output "username" {
  value = aiven_pg.this.pg[0].params[0].user
}

output "password" {
  value = aiven_pg.this.pg[0].params[0].password
}

output "database" {
  value = aiven_pg.this.pg[0].params[0].database_name
}

output "port" {
  value = aiven_pg.this.service_port
}
