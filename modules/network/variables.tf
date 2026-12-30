variable "project_id" {
    description = "GCP project ID"
    type = string
  
}

variable "region" {
    description = "GCP Region"
    type = string
  
}

variable "env" {
    description = "Environment name"
    type = string
  
}

variable "vpc_name" {
    description = "Name of the VPC"
    type = string

  
}

variable "subnet_name" {
    description = "Name of the subnet"
    type = string
  
}

variable "subnet_cidr" {
    description = "CIDR range for subnet "
    type = string
  
}

variable "firewall_rules" {
    description = "List of firewall rules to create"
    type = list(object({
        name = string
        description = optional(string,"")
        direction = optional(string,"INGRESS")
        priority = optional(number,1000)
        source_ranges = optional(list(string), [])
        destination_ranges = optional(list(string), [])
        source_tags   = optional(list(string), [])
        target_tags = optional(list(string), [])
        allow = optional(list(object({
            protocol = string
            ports         = optional(list(string), [])

        })), [])
        deny = optional(list(object({
            protocol = string
            ports = optional(list(string), [])
        })), [])
    }))
    default = []
  
}

variable "enable_nat"{
    description = "Enable Cloud NAT"
    type = bool
    default = true

}

variable "enable_psa" {
  description = "Enable Private Service Access for Cloud SQL"
  type        = bool
  default     = true
}