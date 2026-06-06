resource "azurerm_cosmosdb_account" "cosmosdb_acc" {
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

# Create NoSQL database
resource "azurerm_cosmosdb_sql_database" "nosql_db" {
  name                = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-cosdb-nosqldb01"
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.cosmosdb_acc.name
}

# Container for Users & Transactions (Shared Partition Key for atomic batches)
resource "azurerm_cosmosdb_sql_container" "container" {
  name                = "TransactionsAndUsers"
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.cosmosdb_acc.name
  database_name       = azurerm_cosmosdb_sql_database.nosql_db.name
  partition_key_paths = ["/${var.partition_key_paths}"] 
}

# RBAC: Permission for the Function App on Cosmos DB (Data Reader/Writer)
# Cosmos DB uses its own SQL-specific RBAC model instead of the classic Azure RBAC.
# Here we define the role using a built-in definition ID.
resource "azurerm_cosmosdb_sql_role_assignment" "func_cosmos_rbac" {
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.cosmosdb_acc.name
  role_definition_id  = "${azurerm_cosmosdb_account.cosmosdb_acc.id}/sqlRoleDefinitions/00000000-0000-0000-0000-000000000002" # "Cosmos DB Built-in Data Contributor" role
  principal_id        = var.function_app_identity_principal_id
  scope               = azurerm_cosmosdb_account.cosmosdb_acc.id
}