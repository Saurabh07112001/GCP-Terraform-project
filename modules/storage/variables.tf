variable "project_id" {
    description = "GCP project ID"
    type = string
  
}

variable "region" {
    description = "region of bucket"
    type = string

  
}

variable "env" {
    description = "environemnt for this variable"
    type = string

  
}

variable "assets_bucket_name" {
    description = "name of the assets bucket"
    type = string
    default = "loki777"

  
}

variable "assets_bucket_location" {
    description = "location for this bucket"
    type = string

  
}

variable "app_bucket_name" {
    description = "name for app bucket"
    type = string
    default = "thor777"
  
}

variable "app_bucket_location" {
    description = "location for the app bucket"
    type = string
  
}

variable "lifecycle_delete_days" {
    description = "Days after which objects are deleted"
    type = number
    default = 30

  
}

variable "labels" {
    description = "labels to apply to buckets"
    type = map(string)
    default = {}
  
}