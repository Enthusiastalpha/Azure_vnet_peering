# Azure VNet Peering — Terraform IaC

Bidirectional Azure VNet Peering with two Linux VMs, NSGs,
Key Vault secret management, and remote state.

## Architecture
- 2 Virtual Networks: `10.0.0.0/16` and `10.1.0.0/16`
- 1 Ubuntu 22.04 VM per VNet (Standard_D2s_v3)
- NSG on every subnet (SSH scoped to VirtualNetwork)
- Bidirectional VNet Peering
- Remote state in Azure Blob Storage
- SPN credentials in Azure Key Vault

## Naming Convention
All resources follow CAF: `{type}-{workload}-{env}-{region}-{instance}`
Example: `vm-peering-dev-eus-001`

## Usage
1. Fill in `terraform.tfvars` with your values
2. Run `.\env.ps1` to inject ARM credentials
3. `terraform init`
4. `terraform plan`
5. `terraform apply`

## Files
| File | Purpose |
|------|---------|
| `provider.tf` | Provider + version constraints |
| `backend.tf` | Remote state configuration |
| `locals.tf` | All resource names (single source of truth) |
| `variables.tf` | Input variables with validation |
| `vnet.tf` | VNets, subnets, NSGs, peering |
| `vm.tf` | NICs and Linux VMs |
| `keyvault.tf` | Key Vault data source |
| `outputs.tf` | Resource IDs, IPs, naming preview |
| `terraform.tfvars` | Environment values |