resource "azurerm_resource_group" "ace" {
  name     = var.resource_group_name
  location = var.location

  tags = var.tags
}

data "azurerm_virtual_network" "core" {
  name                = var.vnet_name
  resource_group_name = var.core_resource_group_name
}

data "azurerm_subnet" "ace" {
  name                 = var.ace_subnet_name
  virtual_network_name = data.azurerm_virtual_network.core.name
  resource_group_name  = var.core_resource_group_name
}

data "azurerm_key_vault" "shared" {
  name                = var.key_vault_name
  resource_group_name = var.shared_resource_group_name
}

data "azurerm_client_config" "current" {}

locals {
  # Built rather than read through the azurerm_log_analytics_workspace data source, which also reads
  # the workspace's shared keys into state and into the plan that CI uploads as an artifact.
  log_analytics_workspace_id = "/subscriptions/${data.azurerm_client_config.current.subscription_id}/resourceGroups/${var.shared_resource_group_name}/providers/Microsoft.OperationalInsights/workspaces/${var.log_analytics_workspace_name}"
}

module "ace_environment" {
  source = "./modules/ace-environment"

  name                = var.ace_environment_name
  location            = var.location
  resource_group_name = azurerm_resource_group.ace.name

  log_analytics_workspace_id         = local.log_analytics_workspace_id
  infrastructure_subnet_id           = data.azurerm_subnet.ace.id
  infrastructure_resource_group_name = var.infrastructure_resource_group_name

  logs_destination          = var.logs_destination
  diagnostic_log_categories = var.diagnostic_log_categories

  tags = var.tags
}

resource "azurerm_key_vault_access_policy" "ace_environment" {
  key_vault_id = data.azurerm_key_vault.shared.id

  tenant_id = data.azurerm_client_config.current.tenant_id
  object_id = module.ace_environment.principal_id

  secret_permissions = [
    "Get"
  ]

  certificate_permissions = [
    "Get"
  ]
}