output "state_bucket_name" {
    description = "use this value"
    value = google_storage_bucket.tf_state
}

output "state_bucket_url" {
    description = "gs:// URL of state bucket"
    value = google_storage_bucket.tf_state
  
}