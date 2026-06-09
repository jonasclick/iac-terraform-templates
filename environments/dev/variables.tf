# THIS IS THE ONLY PLACE YOU NEED TO CONFIGURE YOUR ARCHITECTURE,
# it will then get passed on through the whole infrastructure
# in the best case you can leave all other files unmodified

variable "project_abbreviation" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Abbreviation of the project name (e.g. 'zgcn' for Zeitgut Connect)"
}

variable "environment" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Specifies whether this resource is used for 'dev', 'test' or 'prod'."
}

variable "location" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "AWS region, for example 'eu-central-1'"
}

variable "location_abbreviation" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Short region abbreviation used in names (e.g. 'fra' for Frankfurt)"
}

# DYNAMODB CONFIG
variable "database_table_name" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Name of the DynamoDB table."
}

variable "partition_key_name" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Partition key attribute name for the DynamoDB table."
}
