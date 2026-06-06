# FUNCTION APP SPECIFIC VARS
variable "storage_account_name" {
  type        = string
  description = "Storage Account Name"
}

variable "storage_account_access_key" {
  type        = string
  description = "Primary Access Key of Storage Account."
}

variable "service_plan_id" {
  type        = string
  description = "App Service Plan Id"
}

variable "cosmos_db_endpoint" {
  type        = string
  description = "The endpoint URL of the Cosmos DB account."
}

variable "cosmos_db_name" {
  type        = string
  description = "The name of the Cosmos DB database."
}

variable "cosmos_db_container_name" {
  type        = string
  description = "The name of the Cosmos DB container."
}

# GENERAL VARS
variable "project_abbreviation" {
  type        = string
  description = "Abbreviation of the project name (e.g. zgcn for Zeitgut Connect)"
}

variable "environment" {
  type        = string
  description = "Specifies whether this ressource is used for dev test or prod."
}

variable "location" {
  type        = string
  description = "Azure Region"
}

variable "location_abbreviation" {
  type        = string
  description = "Azure Region abbreviation (e.g. chn for Switzerland North)"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group where this resource should be created in."
}
