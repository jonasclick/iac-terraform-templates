# THIS IS THE ONLY PLACE YOU NEED TO CONFIGURE YOUR ARCHITECTURE,
# it will then get passed on through the whole infrastrcture
# in the best case you can leave all other files unmdodified

variable "project_abbreviation" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Abbreviation of the project name (e.g. 'zgcn' for Zeitgut Connect)"
}

variable "environment" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Specifies whether this ressource is used for 'dev', 'test' or 'prod'."
}

variable "location" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Azure Region, for example 'switzerlandnorth'"
}

variable "location_abbreviation" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Azure Region abbreviation (e.g. 'chn' for Switzerland North)"
}

# Resource Group Name omitted here, as it gets dynamically generated inside main.tf

# COSMOS DB CONFIG
variable "database_container_name" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Name of the container (table) inside the NoSQL database (e.g. 'TransactionsAndUsers')."
}

variable "partition_key_paths" {
  type        = string
  default     = "PLEASE CHANGE" # This key needs to have the same vaule on every db entry that requires atomic transactions amongst each other.
  description = "To guarantee atomic transactions within a group, database entries need to be grouped. Provide document json key which determines the group. (e.g. companyId)"
}