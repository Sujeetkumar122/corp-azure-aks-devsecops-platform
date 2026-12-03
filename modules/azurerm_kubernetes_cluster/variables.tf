variable "clusters" {
  description = "Map of AKS Clusters to deploy"
  type = map(object({
    name                       = string
    location                   = string
    resource_group_name        = string
    dns_prefix                 = string
    kubernetes_version         = optional(string, "1.29")
    sku_tier                   = optional(string, "Free")
    node_count                 = optional(number, 2)
    vm_size                    = optional(string, "Standard_D2s_v3")
    vnet_subnet_id             = string
    log_analytics_workspace_id = string
    acr_id                     = optional(string)
    tags                       = optional(map(string), {})
  }))
}
