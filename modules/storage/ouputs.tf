output "assets_bucket_name" {
    description = "name of the bucket"
    value = google_storage_bucket.assets.name
  
}
output "assets_bucket_url" {
    description = "URL for the buckte"
    value = google_storage_bucket.assets.url
  
}

output "assets_bucket_self_link" {
  description = "Self link of the assets bucket"
  value       = google_storage_bucket.assets.self_link
}

output "app_bucket_name" {
  description = "Name of the app bucket"
  value       = google_storage_bucket.app.name
}

output "app_bucket_url" {
  description = "URL of the app bucket"
  value       = google_storage_bucket.app.url
}

output "app_bucket_self_link" {
  description = "Self link of the app bucket"
  value       = google_storage_bucket.app.self_link
}