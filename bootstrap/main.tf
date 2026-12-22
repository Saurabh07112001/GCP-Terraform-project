terraform {
    required_providers {
        google = {
            source = "hashicorp/google"
            version = "~> 7.0"
      }
    }

  }

  provider "google" {
    project = var.project_id
    region = var.region
    
  }

  resource "google_storage_bucket" "tf_state" {
    name = var.state_bucket_name
    project = var.project_id
    location = var.region
    storage_class = "STANDARD"
    force_destroy = false
    labels = var.labels

    uniform_bucket_level_access = true
    public_access_prevention = "enforced"


    versioning {
      enabled = true
      }

      lifecycle_rule {
        condition {
          num_newer_versions = 10
          with_state = "ARCHIVED"
        }
        action {
          type = "Delete"
        }
      }
      lifecycle {
        prevent_destroy = true
      }
    
  }