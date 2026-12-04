data "azurerm_resource_group" "lab" {
  name = var.resource_group_name
}

data "azurerm_client_config" "current" {}
