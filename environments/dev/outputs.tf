output "aks_cluster_ids" {
  description = "IDs of deployed AKS clusters"
  value       = module.aks_clusters.cluster_ids
}

output "aks_fqdns" {
  description = "FQDNs of AKS API servers"
  value       = module.aks_clusters.cluster_fqdns
}

output "acr_login_servers" {
  description = "Login servers for Container Registries"
  value       = module.container_registry.registry_login_servers
}

output "key_vault_uri" {
  description = "URI of the Key Vault"
  value       = module.key_vault.key_vault_uris["sec-kv"]
}
