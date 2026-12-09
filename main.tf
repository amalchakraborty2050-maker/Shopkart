provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "shopkart_rg" {
  name = "ShopKart-RG"
  location = "Central India"
}