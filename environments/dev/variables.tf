variable "project_id" {
    description = "GCP project id"
    type = string
}

variable "region" {
    description = "Default region"
    type = string
    default = "asia-south1"
}

variable "zones" {
    description = "zone for compute resources"
    type = list(string)
    default = [ "asia-south1-a", "asia-south1-b" ]

}

variable "subnet_cidr" {
    description = "primary subnet CIDR"
    type = string
    default = "10.10.0.0/24"
}

variable "machine_type" {
    description = "compute engine machine type"
    type = string
    default = "e2-micro"

  
}
variable "sql_tier" {
  description = "Cloud SQL tier"
  type        = string
  default     = "db-f1-micro"
}

variable "db_password" {
  description = "Cloud SQL user password"
  type        = string
  sensitive   = true
}

variable "env" {
  description = "Environment name"
  type        = string
  default     = "dev"
}