variable "database_table_name" {
  type        = string
  description = "Name of the DynamoDB table."
}

variable "partition_key_name" {
  type        = string
  description = "Partition key attribute name for the DynamoDB table."
}

variable "project_abbreviation" {
  type        = string
  description = "Abbreviation of the project name."
}

variable "environment" {
  type        = string
  description = "Environment name."
}

variable "location" {
  type        = string
  description = "AWS region."
}

variable "location_abbreviation" {
  type        = string
  description = "Short region abbreviation used in resource names."
}
