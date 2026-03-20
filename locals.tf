# ─────────────────────────────────────────────────────────────────────────────
# locals.tf — Single source of truth for ALL resource names.
#
# Convention (Microsoft CAF-aligned):
#   {resource-type-prefix}-{workload}-{environment}-{azure-region-short}-{instance}
#
# Examples:
#   vnet-peering-dev-eaus-001
#   vm-peering-prod-eaus-001
#   nsg-peering-staging-eaus-001
#
# Every resource name in vnet.tf, vm.tf, and outputs.tf references a local
# here — nothing is constructed inline in resource blocks.
# ─────────────────────────────────────────────────────────────────────────────

locals {

  # ── Short region code (extend map as you deploy to more regions) ────────────
  region_short = lookup(
    {
      "eastus"            = "eus"
      "eastus2"           = "eus2"
      "westus"            = "wus"
      "westus2"           = "wus2"
      "westeurope"        = "weu"
      "northeurope"       = "neu"
      "southeastasia"     = "sea"
      "australiaeast"     = "aue"
      "centralindia"      = "cin"
      "uksouth"           = "uks"
    },
    var.location,
    var.location  # fallback: use the raw location string if not in map
  )

  # ── Base segment shared by every name ───────────────────────────────────────
  # Pattern: {workload}-{env}-{region}
  base = "${var.project}-${var.environment}-${local.region_short}"

  # ── Tags ────────────────────────────────────────────────────────────────────
  common_tags = {
    environment = var.environment
    project     = var.project
    owner       = var.owner
    region      = var.location
    managed_by  = "terraform"
  }

  # NOTE: Resource Group is pre-existing infrastructure — no computed name here.
  # It is looked up via data "azurerm_resource_group" "main" in vnet.tf,
  # using var.resource_group_name supplied in terraform.tfvars.

  # ── Virtual Networks ────────────────────────────────────────────────────────
  # vnet-{workload}-{env}-{region}-{instance}
  vnet1_name = "vnet-${local.base}-001"
  vnet2_name = "vnet-${local.base}-002"

  # ── Subnets ─────────────────────────────────────────────────────────────────
  # snet-{workload}-{env}-{region}-{instance}
  subnet1_name = "snet-${local.base}-001"
  subnet2_name = "snet-${local.base}-002"

  # ── Network Security Groups ──────────────────────────────────────────────────
  # nsg-{workload}-{env}-{region}-{instance}
  nsg1_name = "nsg-${local.base}-001"
  nsg2_name = "nsg-${local.base}-002"

  # ── VNet Peerings ───────────────────────────────────────────────────────────
  # peer-{source-instance}-to-{target-instance}-{env}
  peer1_name = "peer-001-to-002-${var.environment}"
  peer2_name = "peer-002-to-001-${var.environment}"

  # ── Network Interfaces ──────────────────────────────────────────────────────
  # nic-{workload}-{env}-{region}-{instance}
  nic1_name = "nic-${local.base}-001"
  nic2_name = "nic-${local.base}-002"

  # ── Virtual Machines ────────────────────────────────────────────────────────
  # vm-{workload}-{env}-{region}-{instance}
  vm1_name = "vm-${local.base}-001"
  vm2_name = "vm-${local.base}-002"

  # ── OS Disks ────────────────────────────────────────────────────────────────
  # osdisk-{workload}-{env}-{region}-{instance}
  osdisk1_name = "osdisk-${local.base}-001"
  osdisk2_name = "osdisk-${local.base}-002"
}
