# Resource Group
resource "azurerm_resource_group" "rg" {
  name     = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-rg"
  location = var.location
}