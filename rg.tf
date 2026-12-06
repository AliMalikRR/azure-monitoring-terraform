// Resource group for monitoring
resource "azurerm_resource_group" "rg_monitoring" {
  name     = "rg-Monitoring-Prod"
  location = var.region
}

// Resource group for compute
resource "azurerm_resource_group" "rg_compute" {
  name     = "rg-Compute"
  location = var.region
}

// Resource group for networking
resource "azurerm_resource_group" "rg_networking" {
  name     = "rg-Networking"
  location = var.region
}