environment = "prod"
location    = "eastus2"

common_tags = {
  Environment = "prod"
  Project     = "AKS-DevSecOps-Platform"
  ManagedBy   = "Terraform"
  Compliance  = "CIS-Kubernetes-Baseline"
  SLA         = "99.95-High-Availability"
}

resource_groups = {
  "aks" = {
    name     = "rg-prod-corp-aks-eastus2-01"
    location = "eastus2"
  }
  "ops" = {
    name     = "rg-prod-corp-aks-ops-eastus2-01"
    location = "eastus2"
  }
  "sec" = {
    name     = "rg-prod-corp-aks-sec-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "aks-vnet" = {
    name                = "vnet-prod-corp-aks-eastus2-01"
    location            = "eastus2"
    resource_group_name = "rg-prod-corp-aks-eastus2-01"
    address_space       = ["10.120.0.0/16"]
  }
}

subnets = {
  "aks-nodes" = {
    name                = "snet-prod-aks-nodes-01"
    vnet_key            = "aks-vnet"
    resource_group_name = "rg-prod-corp-aks-eastus2-01"
    prefix              = "10.120.0.0/20"
  }
  "aks-sec" = {
    name                = "snet-prod-aks-sec-01"
    vnet_key            = "aks-vnet"
    resource_group_name = "rg-prod-corp-aks-eastus2-01"
    prefix              = "10.120.16.0/24"
  }
}

key_vault_sku  = "premium"
acr_sku        = "Premium"
aks_sku_tier   = "Standard"
aks_node_count = 3
aks_vm_size    = "Standard_D4s_v5"
