resource "azurerm_linux_function_app" "example" {
  name                = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-funcapp01"
  resource_group_name = var.resource_group_name
  location            = var.location

  storage_account_name       = var.storage_account_name
  storage_account_access_key = var.storage_account_access_key
  service_plan_id            = var.service_plan_id

  site_config {
    application_stack {
      node_version = "24" # NODE.js runtime
    }
    
    # Easy Auth Konfiguration (Vorschalten des Authentifizierungs-Proxies)
    auth_settings {
      enabled          = true
      unauthenticated_client_action = "RedirectToLoginPage" # Blockiert anonyme Requests direkt am Gateway
      default_provider = "Google" # Oder "Apple" / "MicrosoftAccount"
    }
  }

  # Activate Managed Identity (SystemAssigned generates password-less identity for RBAC)
  identity {
    type = "SystemAssigned"
  }

  # ENV vars for the app (no passwords, only endpoints!)
  app_settings = {
    "COSMOS_DB_ENDPOINT" = azurerm_cosmosdb_account.cosmos.endpoint
    "COSMOS_DB_NAME"     = azurerm_cosmosdb_sql_database.db.name
    "COSMOS_CONTAINER"   = azurerm_cosmosdb_sql_container.container.name
  }
}