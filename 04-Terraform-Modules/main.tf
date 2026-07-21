terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}

  subscription_id = "1e882c74-1924-4b50-b57b-e8b52053b6c0"

  resource_provider_registrations = "none"
}

data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

module "storage_account" {
  source = "./modules/storage-account"

  storage_account_name = var.storage_account_name
  resource_group_name  = data.azurerm_resource_group.existing.name
  location             = data.azurerm_resource_group.existing.location

  environment = local.environment
  project     = local.project_name
}
