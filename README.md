# Corporate Azure AKS DevSecOps Platform

## Overview
Enterprise-grade, modular **Azure Kubernetes Service (AKS) DevSecOps Platform** engineered with 100% pure Terraform HCL. Integrates private **Azure Container Registry (ACR)** with RBAC `AcrPull` Managed Identity bindings, **Azure Key Vault CSI Secrets Store Provider**, **Container Insights (Log Analytics)**, and **Azure CNI** VNet networking across isolated `dev` and `prod` environments.

---

## Architecture Topology
```text
+----------------------------------------------------------------------------------------------------+
|                             AZURE KUBERNETES SERVICE (AKS) DEVSECOPS PLATFORM                      |
|                                                                                                    |
|  [ Virtual Network ] (10.110.0.0/16)                                                               |
|   ├── [ snet-aks-nodes ]   ──► AKS Cluster (Azure CNI, SystemAssigned MI, RBAC, CSI KeyVault)      |
|   └── [ snet-aks-sec ]     ──► Azure Key Vault + Azure Container Registry (ACR, admin_enabled=false)|
|                                                                                                    |
|  [ Observability & Governance ]                                                                    |
|   ├── Log Analytics Workspace + Container Insights (OMS Agent)                                     |
|   └── Role Assignment: AKS Kubelet Identity ──(AcrPull)──► ACR                                     |
+----------------------------------------------------------------------------------------------------+
```

---

## Repository Directory Structure
Zero loose `.tf` files in root.
```text
corp-azure-aks-devsecops-platform/
├── .gitignore
├── .tflint.hcl                        # Enterprise TFLint Azure ruleset
├── README.md                          # Architecture & operational runbook
├── environments/
│   ├── dev/                           # provider.tf, data.tf, variables.tf, main.tf, outputs.tf, checks.tf, terraform.tfvars
│   └── prod/                          # provider.tf, data.tf, variables.tf, main.tf, outputs.tf, checks.tf, terraform.tfvars
└── modules/
    ├── azurerm_resource_group/
    ├── azurerm_virtual_network/
    ├── azurerm_container_registry/
    ├── azurerm_log_analytics/
    ├── azurerm_key_vault/
    └── azurerm_kubernetes_cluster/
```

---

## Quick Start
```bash
cd environments/dev
terraform init
terraform plan -out=dev.tfplan
terraform apply dev.tfplan
```
