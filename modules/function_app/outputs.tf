output "azurerm_linux_function_app_identity_principal_id" {
    value = azurerm_linux_function_app.func_app.identity[0].principal_id
    description = "Required for function app to get RBAC permission on Cosmos DB (Data Reader/Writer)"
}