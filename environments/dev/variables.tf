# THIS IS THE ONLY PLACE YOU NEED TO SPECIFY YOUR NAMING,
# it will then get passed on through the whole infrastrcture

variable "project_abbreviation" {
  type        = string
  default     = "zgcn"
  description = "Abbreviation of the project name (e.g. zgcn for Zeitgut Connect)"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Specifies whether this ressource is used for dev test or prod."
}

variable "location" {
  type        = string
  default     = "switzerlandnorth"
  description = "Azure Region"
}

variable "location_abbreviation" {
  type        = string
  default     = "chn"
  description = "Azure Region abbreviation (e.g. chn for Switzerland North)"
}

# Resource Group Name omitted here, as it gets dynamically generated inside main.tf

# COSMOS DB CONFIG
variable "database_container_name" {
  type        = string
  default     = "TransactionsAndUsers"
  description = "Name of the container (table) inside the NoSQL database."
}

variable "partition_key_paths" {
  type        = string
  default     = "associationId" # This key needs to have the same vaule on every db entry that requires atomic transactions amongst each other.
  description = "To guarantee atomic transactions within a group, database entries need to be grouped. Provide document json key which determines the group."
}