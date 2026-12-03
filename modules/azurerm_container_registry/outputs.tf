output "registry_ids" {
  description = "Map of ACR IDs"
  value       = { for k, v in azurerm_container_registry.acr : k => v.id }
}

output "registry_login_servers" {
  description = "Map of ACR login server URLs"
  value       = { for k, v in azurerm_container_registry.acr : k => v.login_server }
}
