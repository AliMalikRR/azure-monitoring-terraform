// Resource group
resource "azurerm_resource_group" "rg_monitoring" {
  name     = "rg-Monitoring-Prod"
  location = var.region
}

// Storage account for remote state
resource "azurerm_storage_account" "tfstate" {
  name                = "sttfstateamalik001"
  resource_group_name = azurerm_resource_group.rg_monitoring.name
  location            = var.region

  account_tier             = "Standard"
  account_replication_type = "LRS"

  account_kind = "StorageV2"

  public_network_access_enabled = true

  min_tls_version = "TLS1_2"
}

// Blob container
resource "azurerm_storage_container" "tfstate" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.tfstate.id
  container_access_type = "private"
}

// Resource group for compute
resource "azurerm_resource_group" "rg_compute" {
  name     = "rg-Compute"
  location = var.region
}