variable "project_id" {
    type = string
  
}

variable "env" {
    type = string
  
}

variable "network" {
    description = "Self link of the VPC the backends VMs are in"
    type = string
  
}

variable "backends" {
    description = "one backend service per entry"
    type = map(object({
        instance_group_name = string
        paths = list(string)   #url path routed to this backend
        port_name = string
        port = number
        health_check_path = string
    }))
  
}

variable "default_backend" {
    description = "key in var.backends that recieves unmatched requests"
    type = string 
}
