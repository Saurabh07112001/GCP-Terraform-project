locals { 
    commmon_labels = merge(
        {
            env = var.env
            managed_by = "terraform"
            app_owner = "saurabh"

        },
        var.labels
    )
  
}

resource "google_storage_bucket" "assets" {
    name = var.assets_bucket_name
    location = var.assets_bucket_location
    project = var. project_id
    force_destroy = true
    labels = local.commmon_labels
    public_access_prevention = "enforced"
    uniform_bucket_level_access = true
    lifecycle_rule {
      condition {
        age = var.lifecycle_delete_days
      }
      action {
        type = "Delete"
      }
    }

    versioning {
      enabled = false
    }
}

resource "google_storage_bucket" "app" {
    name = var.app_bucket_name
    location = var.app_bucket_location
    project = var. project_id
    force_destroy = true
    labels = local.commmon_labels
    public_access_prevention = "enforced"
    uniform_bucket_level_access = true
    lifecycle_rule {
      condition {
        age = var.lifecycle_delete_days
      }
      action {
        type = "Delete"
      }
    }
  
}