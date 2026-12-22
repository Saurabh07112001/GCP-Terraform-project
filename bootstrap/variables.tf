variable "project_id"{
    description = "GCP project ID that would own the state bucket"
    type = string
}

variable "region" {
    description = "Region for state bucket "
    type = string
    default = "asia-south1"
}

variable "state_bucket_name" {
    description = "globally unique bucket name"
    type = string
}

variable "labels" {
    description = "Labels applied to bucket"
    type = map(string)
    default = {
      "managedby" = "terraform"
      purpose = "tf-state"

    }
}