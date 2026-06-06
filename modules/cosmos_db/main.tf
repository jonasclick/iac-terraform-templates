resource "azurerm_cosmosdb_account" "cosmos" {
  name                = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-cosdb-acc01"
  resource_group_name = var.resource_group_name
  location            = var.location
  offer_type          = "Standard"
  kind                = "GlobalDocumentDB"

  # Enables the global Free Tier for this subscription (1000 RU/s + 25GB free)
  free_tier_enabled = true

  # Enables Serverless mode (important for no cost during inactivity)
  capabilities {
    name = "EnableServerless"
  }

  # Consistency level set to "Strong" for ACID guarantee
  consistency_policy {
    consistency_level = "Strong"
  }

  geo_location {
    location          = var.location
    failover_priority = 0
  }
}