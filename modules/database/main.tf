locals {
  name_prefix="${var.env}-${var.instance_name}"

}

#cloud SQL instance

resource "google_sql_database_instance" "postgres" {
    name = local.name_prefix
    database_version = var.database_version
    region = var.region
    project = var.project_id

    #deletion protection
    deletion_protection = var.deletion_protection
  

    settings{
        tier = var.tier
        availability_type = var.availability_type
        disk_size = var.disk_size
        disk_type = var.disk_type
        
        ip_configuration {
            ipv4_enabled = false
            private_network = var.vpc_self_link
        }

        backup_configuration {
            enabled = false
        }

        maintenance_window {
            day = 7 
            hour = 3

        }

    }

    depends_on = [var.psa_connection_id]

    lifecycle {
        prevent_destroy = false
    }
}

resource "google_sql_database" "appdb" {
    name = var.db_name
    instance  = google_sql_database_instance.postgres.name
    project = var.project_id
}

resource "google_sql_user" "appuser" {
    name = var.db_user
    instance = google_sql_database_instance.postgres.name
    project = var.project_id
    password = var.db_password
}


