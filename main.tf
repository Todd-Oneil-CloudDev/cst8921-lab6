terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "main" {
    name = var.resource_group_name
    location = var.location
}

resource "azurerm_storage_account" "main" {
  name = var.storage_account_name
  location = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  account_kind = "StorageV2" # Not Heirarchical
  account_tier = "Standard" # Normal Storage
  account_replication_type = "LRS" # Local Redundency

  https_traffic_only_enabled = true
  min_tls_version = "TLS1_2"
  allow_nested_items_to_be_public = false # allow blob public access=False
}

resource "azurerm_storage_account_static_website" "website" {
  storage_account_id = azurerm_storage_account.main.id
  index_document = "index.html"
  error_404_document = "404.html"
}

output "primary_endpoint" {
  description = "URL for the static website"
  value = azurerm_storage_account.main.primary_web_endpoint
}