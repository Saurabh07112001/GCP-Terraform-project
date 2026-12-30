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



variable "servers" {
    description = "the key is used as named port name "
    type = map(object({
        vm_name = string
        instance_group_name = string
        zone = string
        port = number
        tags = list(string)
    }))
  
}

variable "machine_type" {
    type = string
    default = "e2-small"
  
}

variable "image" {
    type = string
    default = "debian-cloud/debian-13"
  
}

variable "network" {
    type=string
    default = "dev-vpc"
}

variable "subnetwork" {
  description = "Subnetwork ID or self_link for the compute VMs"
  type        = string
}

