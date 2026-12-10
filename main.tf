terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "shopkart_rg" {
  name = "shopkart-rg2"
  location = "Southeast Asia"
}

resource "azurerm_container_registry" "shopkart_acr" {
  name = "shopkartacr123"
  resource_group_name = azurerm_resource_group.shopkart_rg.name
  location = azurerm_resource_group.shopkart_rg.location
  sku = "Basic"
  admin_enabled = true
}

resource "azurerm_kubernetes_cluster" "shopkart_aks" {
  name = "shopkart-aks"
  location = azurerm_resource_group.shopkart_rg.location
  resource_group_name = azurerm_resource_group.shopkart_rg.name
  dns_prefix = "shopkartaks"

  default_node_pool {
    name = "default"
    node_count = 1
    vm_size = "Standard_B2s"
  }

  identity {
    type = "SystemAssigned"
  }
}
