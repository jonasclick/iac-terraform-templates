resource "azurerm_linux_function_app" "func_app" {
  name                = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-funcapp01"
  resource_group_name = var.resource_group_name
  location            = var.location

  storage_account_name       = var.storage_account_name
  storage_account_access_key = var.storage_account_access_key
  service_plan_id            = var.service_plan_id

  site_config {
    application_stack {
      node_version = "24" # Node.js runtime
    }
  }

  # Easy Auth configuration (enables the front-facing authentication proxy)
  auth_settings {
    enabled                       = true
    unauthenticated_client_action = "RedirectToLoginPage" # Blocks anonymous requests directly at the gateway
    default_provider              = "MicrosoftAccount"    # Or "Apple" / "Google"
  }

  # Activate Managed Identity (SystemAssigned generates password-less identity for RBAC)
  identity {
    type = "SystemAssigned"
  }

  # ENV vars for the app (no passwords, only endpoints!)
  app_settings = {
    "COSMOS_DB_ENDPOINT" = var.cosmos_db_endpoint
    "COSMOS_DB_NAME"     = var.cosmos_db_name
    "COSMOS_CONTAINER"   = var.cosmos_db_container_name
  }
}