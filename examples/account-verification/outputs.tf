output "cognito_user_pool_id" {
  value = module.cognito.user_pool_id
}

output "cognito_client_id" {
  value = module.cognito.client_id
}

output "profiles_table_name" {
  value = module.profiles_table.table_name
}

output "profile_photos_bucket" {
  value = module.profile_photos_bucket.bucket_name
}

output "event_bus_name" {
  value = module.eventbridge.event_bus_name
}