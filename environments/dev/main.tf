# ==============================================================================
# Azure AKS DevSecOps Platform Orchestration - Development
# ==============================================================================

module "resource_groups" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}

module "virtual_networks" {
  source     = "../../modules/azurerm_virtual_network"
  vnets      = var.vnets
  subnets    = var.subnets
  depends_on = [module.resource_groups]
}

module "log_analytics" {
  source = "../../modules/azurerm_log_analytics"
  workspaces = {
    "aks-law" = {
      name                = "log-${var.environment}-corp-aks-01"
      location            = var.location
      resource_group_name = var.resource_groups["ops"].name
      retention_in_days   = 30
      tags                = var.common_tags
    }
  }
  depends_on = [module.resource_groups]
}

module "container_registry" {
  source = "../../modules/azurerm_container_registry"
  registries = {
    "corp-acr" = {
      name                = "acr${var.environment}corpdevsecops01"
      resource_group_name = var.resource_groups["aks"].name
      location            = var.location
      sku                 = var.acr_sku
      admin_enabled       = false
      tags                = var.common_tags
    }
  }
  depends_on = [module.resource_groups]
}

module "key_vault" {
  source = "../../modules/azurerm_key_vault"
  key_vaults = {
    "sec-kv" = {
      name                       = "kv-${var.environment}-akssec-01"
      location                   = var.location
      resource_group_name        = var.resource_groups["sec"].name
      tenant_id                  = data.azurerm_client_config.current.tenant_id
      sku_name                   = var.key_vault_sku
      soft_delete_retention_days = 7
      purge_protection_enabled   = false
      tags                       = var.common_tags
    }
  }
  depends_on = [module.resource_groups]
}

module "aks_clusters" {
  source = "../../modules/azurerm_kubernetes_cluster"
  clusters = {
    "primary" = {
      name                       = "aks-${var.environment}-corp-eastus2-01"
      location                   = var.location
      resource_group_name        = var.resource_groups["aks"].name
      dns_prefix                 = "aks-${var.environment}-corp"
      kubernetes_version         = "1.29"
      sku_tier                   = var.aks_sku_tier
      node_count                 = var.aks_node_count
      vm_size                    = var.aks_vm_size
      vnet_subnet_id             = module.virtual_networks.subnet_ids["aks-nodes"]
      log_analytics_workspace_id = module.log_analytics.workspace_ids["aks-law"]
      acr_id                     = module.container_registry.registry_ids["corp-acr"]
      tags                       = var.common_tags
    }
  }
  depends_on = [module.virtual_networks, module.log_analytics, module.container_registry, module.key_vault]
}
