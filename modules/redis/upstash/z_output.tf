output "port" {
  value = upstash_redis_database.this.port
}

output "host" {
  value = upstash_redis_database.this.endpoint
}

output "username" {
  value = "default"
}

output "password" {
  value = upstash_redis_database.this.password
}

output "id" {
  value = upstash_redis_database.this.id
}