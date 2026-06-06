output "alias_resource_id" {
  description = "The resource id of the created subscription alias"
  value       = azapi_resource.subscription_alias.id
}

output "response_body" {
  description = "Raw response body returned by the azapi call (may include provisioning state and subscription id when ready)"
  value       = azapi_resource.subscription_alias.response_body
}
