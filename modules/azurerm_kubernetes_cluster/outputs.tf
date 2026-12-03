output "cluster_ids" {
  description = "Map of AKS cluster IDs"
  value       = { for k, v in azurerm_kubernetes_cluster.aks : k => v.id }
}

output "cluster_fqdns" {
  description = "Map of AKS API server FQDNs"
  value       = { for k, v in azurerm_kubernetes_cluster.aks : k => v.fqdn }
}
