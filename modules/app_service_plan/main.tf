resource "azurerm_service_plan" "asp" {
  name                = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-asp01"
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = "Y1" # Y1 dynamic "Consumption" Plan for maximum cost efficiency
}