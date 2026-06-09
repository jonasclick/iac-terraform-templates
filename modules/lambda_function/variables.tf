variable "function_package_path" {
  type        = string
  description = "Path to the Lambda deployment zip file."
}

variable "function_package_hash" {
  type        = string
  description = "Base64 SHA256 hash of the Lambda deployment package."
}

variable "table_name" {
  type        = string
  description = "The DynamoDB table name."
}

variable "table_arn" {
  type        = string
  description = "The DynamoDB table ARN."
}

variable "log_retention_days" {
  type        = number
  description = "CloudWatch log retention in days."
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
