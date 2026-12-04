terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-Monitoring-Prod"
    storage_account_name = "sttfstateamalik001"
    container_name       = "tfstate"
    key                  = "monitoring-dev.tfstate"
  }
}

provider "azurerm" {
  features {}
}