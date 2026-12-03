resource "azurerm_kubernetes_cluster" "aks" {
  for_each = var.clusters

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  dns_prefix          = each.value.dns_prefix
  kubernetes_version  = each.value.kubernetes_version
  sku_tier            = each.value.sku_tier

  default_node_pool {
    name           = "systempool"
    node_count     = each.value.node_count
    vm_size        = each.value.vm_size
    vnet_subnet_id = each.value.vnet_subnet_id
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin = "azure"
    service_cidr   = "10.240.0.0/16"
    dns_service_ip = "10.240.0.10"
  }

  oms_agent {
    log_analytics_workspace_id = each.value.log_analytics_workspace_id
  }

  key_vault_secrets_provider {
    secret_rotation_enabled = true
  }

  role_based_access_control_enabled = true

  tags = each.value.tags
}

resource "azurerm_role_assignment" "acr_pull" {
  for_each = {
    for k, v in var.clusters : k => v
    if v.acr_id != null
  }

  principal_id                     = azurerm_kubernetes_cluster.aks[each.key].kubelet_identity[0].object_id
  role_definition_name             = "AcrPull"
  scope                            = each.value.acr_id
  skip_service_principal_aad_check = true
}
