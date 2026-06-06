output "cosmos_db_name" {
  value       = azurerm_cosmosdb_sql_database.nosql_db.name
  description = "The name of the Cosmos DB database."
}

output "cosmos_db_endpoint" {
  value       = azurerm_cosmosdb_account.cosmosdb_acc.endpoint
  description = "The endpoint URL of the Cosmos DB account."
}

output "cosmos_db_container_name" {
  value       = azurerm_cosmosdb_sql_container.container.name
  description = "The name of the Cosmos DB container."
}