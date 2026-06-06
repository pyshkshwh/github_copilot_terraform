terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0"
    }
    azapi = {
      source  = "azure/azapi"
      version = ">= 1.0"
    }
  }
}

provider "azurerm" {
  features = {}
}

provider "azapi" {
  # Uses the same authentication that azurerm uses (Azure CLI, Environment, Managed Identity, etc.)
}
