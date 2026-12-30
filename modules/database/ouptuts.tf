output "instance_name" {
    description = "name of cloud sql instance"
    value = google_sql_database_instance.postgres.name
}

output "instance_connection_name" {
    description = "connection name (project:regiom:instance)"
    value = google_sql_database_instance.postgres.connection_name
  
}

output "instance_self_link" {
    description = "self link of the instance"
    value = google_sql_database_instance.postgres.self_link

}

output "private_ip_address" {
    description = "private IP address of the instance"
    value  = google_sql_database_instance.postgres.private_ip_address  
}

output "database_name" {
    description = "name of the database"
    value = google_sql_database.appdb.name
  
}

output "db_user" {
    description = "database username"
    value = google_sql_user.appuser.name
}

output "connection_string" {
    description = "PostgressSQL connection string"
    value ="postgresql://${google_sql_user.appuser.name}:${var.db_password}@${google_sql_database_instance.postgres.private_ip_address}:5432/${google_sql_database.appdb.name}"
  sensitive   = true
  
}