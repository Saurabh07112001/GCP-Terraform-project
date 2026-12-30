# Network Outputs
output "vpc_id" {
  value = module.network.vpc_id
}

output "subnet_id" {
  value = module.network.subnet_id
}

# Database Outputs
output "sql_instance_name" {
  value = module.database.instance_name
}

output "sql_private_ip" {
  value = module.database.private_ip_address
}

output "sql_connection_name" {
  value = module.database.instance_connection_name
}

output "database_name" {
  value = module.database.database_name
}

output "db_user" {
  value = module.database.db_user
}

# Sensitive - be careful!
output "connection_string" {
  value     = module.database.connection_string
  sensitive = true
}