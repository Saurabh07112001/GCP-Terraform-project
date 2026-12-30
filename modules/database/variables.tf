variable "project_id" {
    description = "GCP Project ID"
    type = string
  
}

variable "region" {
    description = "Region"
    type = string
  
}

variable "env" {
    description = "Environment name"
    type = string
}

variable "instance_name" {
    description = "Name of instance"
    type = string
}

variable "database_version" {
    description = "version the db can use"
    type = string
    default     = "POSTGRES_15"
}

variable "tier" {
    description = "Machine tier"
    type = string
    default = "db-f1-micro"
}

variable "disk_size" {
    description = "Disk size in GB"
    type = number
    default = 10

}

variable "disk_type" {
    description = "Disk type (PD_SSD or PD_HDD)"
    type = string
    default = "PD_SSD"  
}

variable "availability_type" {
    description = "Zonal or regional"
    type = string
    default = "ZONAL"
    
  
}

variable "vpc_self_link" {
    description = "self link of the VPC (from netwok module)"
    type = string
  
}

variable "psa_connection_id" {
    description = "ID of PSA connection (from network module)"
    type = string
  
}

variable "db_name" {
    description = "name of the DB to create"
    type = string
    default = "appdb"
  
}

variable "db_user" {
    description = "user name"
    type = string
    default = "appuser"
  
}

variable "db_password" {
    description = "database password (sensitive!)"
    type = string
    sensitive = true
}

variable "deletion_protection" {
    description = "prevent accidental deletion"
    type = bool
    default = false
  
}

