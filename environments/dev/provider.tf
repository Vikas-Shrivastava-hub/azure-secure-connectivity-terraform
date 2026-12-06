terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.14.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "mono-dev-shared-rg"
    storage_account_name = "strmono"
    container_name       = "tfstates"
    key                  = "pe.tfstate"
  }
}
provider "azurerm" {
  features {}
  subscription_id = "a0af25b9-387e-4c4e-9aa7-0904558bfa48"

}
