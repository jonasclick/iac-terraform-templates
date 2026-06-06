# Resource Group
resource "azurerm_resource_group" "rg" {
  name     = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-rg"
  location = var.location
}

module "cosmos_db" {
  source = "../../modules/cosmos_db"

  # General VARS
  project_abbreviation  = var.project_abbreviation
  resource_group_name   = azurerm_resource_group.rg.name
  environment           = var.environment
  location              = var.location
  location_abbreviation = var.location_abbreviation

  # Resouce Specific VARS
  database_container_name            = var.database_container_name
  partition_key_paths                = var.partition_key_paths
  function_app_identity_principal_id = module.func_app.identity_principal_id
}

module "storage_account" {
  source = "../../modules/storage_account"

  # General VARS
  project_abbreviation  = var.project_abbreviation
  resource_group_name   = azurerm_resource_group.rg.name
  environment           = var.environment
  location              = var.location
  location_abbreviation = var.location_abbreviation
}

module "app_service_plan" {
  source = "../../modules/app_service_plan"

  # General VARS
  project_abbreviation  = var.project_abbreviation
  resource_group_name   = azurerm_resource_group.rg.name
  environment           = var.environment
  location              = var.location
  location_abbreviation = var.location_abbreviation
}

module "func_app" {
  source = "../../modules/function_app"

  # General VARS
  project_abbreviation  = var.project_abbreviation
  resource_group_name   = azurerm_resource_group.rg.name
  environment           = var.environment
  location              = var.location
  location_abbreviation = var.location_abbreviation

  # Resouce Specific VARS
  service_plan_id            = module.app_service_plan.id
  storage_account_name       = module.storage_account.name
  storage_account_access_key = module.storage_account.primary_access_key

  cosmos_db_endpoint       = module.cosmos_db.endpoint
  cosmos_db_name           = module.cosmos_db.name
  cosmos_db_container_name = module.cosmos_db.container_name
}