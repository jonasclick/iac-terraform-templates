# COSMOS-DB SPECIFIC VARS
variable "database_container_name" {
  type        = string
  description = "Name of the container (table) inside the NoSQL database."
}

variable "partition_key_paths" {
  type        = string
  description = "To guarantee atomic transactions within a group, database entries need to be grouped. Provide document json key which determines the group."
}

variable "function_app_identity_principal_id" {
  type        = string
  description = "Required for function app to get RBAC permission on Cosmos DB (Data Reader/Writer)"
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
