terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.90"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "hub" {
  name     = "rg-hub-${var.environment}-${var.location_short}"
  location = var.location
  tags     = var.tags
}

module "hub" {
  source              = "../../modules/hub"
  resource_group_name = azurerm_resource_group.hub.name
  location            = var.location
  environment         = var.environment
  hub_address_space   = var.hub_address_space
  tags                = var.tags
}

module "spokes" {
  source              = "../../modules/spoke"
  for_each            = var.spokes
  spoke_name          = each.key
  resource_group_name = azurerm_resource_group.hub.name
  location            = var.location
  address_space       = each.value.address_space
  subnets             = each.value.subnets
  hub_vnet_id         = module.hub.hub_vnet_id
  hub_vnet_name       = module.hub.hub_vnet_name
  firewall_private_ip = module.hub.firewall_private_ip
  tags                = var.tags
}
