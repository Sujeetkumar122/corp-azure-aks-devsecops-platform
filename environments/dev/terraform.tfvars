environment = "dev"
location    = "eastus2"

common_tags = {
  Environment = "dev"
  Project     = "AKS-DevSecOps-Platform"
  ManagedBy   = "Terraform"
  Compliance  = "CIS-Kubernetes-Baseline"
}

resource_groups = {
  "aks" = {
    name     = "rg-dev-corp-aks-eastus2-01"
    location = "eastus2"
  }
  "ops" = {
    name     = "rg-dev-corp-aks-ops-eastus2-01"
    location = "eastus2"
  }
  "sec" = {
    name     = "rg-dev-corp-aks-sec-eastus2-01"
    location = "eastus2"
  }
}

vnets = {
  "aks-vnet" = {
    name                = "vnet-dev-corp-aks-eastus2-01"
    location            = "eastus2"
    resource_group_name = "rg-dev-corp-aks-eastus2-01"
    address_space       = ["10.110.0.0/16"]
  }
}

subnets = {
  "aks-nodes" = {
    name                = "snet-dev-aks-nodes-01"
    vnet_key            = "aks-vnet"
    resource_group_name = "rg-dev-corp-aks-eastus2-01"
    prefix              = "10.110.0.0/20"
  }
  "aks-sec" = {
    name                = "snet-dev-aks-sec-01"
    vnet_key            = "aks-vnet"
    resource_group_name = "rg-dev-corp-aks-eastus2-01"
    prefix              = "10.110.16.0/24"
  }
}

key_vault_sku  = "standard"
acr_sku        = "Standard"
aks_sku_tier   = "Free"
aks_node_count = 2
aks_vm_size    = "Standard_D2s_v3"
