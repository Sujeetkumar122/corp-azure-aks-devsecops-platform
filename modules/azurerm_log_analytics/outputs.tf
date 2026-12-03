output "workspace_ids" {
  description = "Map of Log Analytics Workspace IDs"
  value       = { for k, v in azurerm_log_analytics_workspace.law : k => v.id }
}
