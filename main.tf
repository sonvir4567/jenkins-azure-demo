
provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-ram-dev"
  location = "East US"

  tags = {
    Environment = "Dev"
    Owner       = "Rambir"
  }
}

output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}
