terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "tf-test-rg" {
  name     = "tf-test-rg"
  location = "West Europe"
}

resource "azurerm_storage_account" "tf-test-sa" {
  name                     = "tf-test-sa"
  resource_group_name      = azurerm_resource_group.tf-test-rg.name
  location                 = azurerm_resource_group.tf-test-rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}