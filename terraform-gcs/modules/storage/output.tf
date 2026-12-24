output "bucket_name" {
  value = google_storage_bucket.main.name
}

output "bucket_id" {
  value = google_storage_bucket.main.id
}

output "bucket_self_link" {
  value = google_storage_bucket.main.self_link
}

output "bucket_location" {
  value = google_storage_bucket.main.location
}