# THIS IS THE ONLY PLACE YOU NEED TO CONFIGURE YOUR ARCHITECTURE,
# it will then get passed on through the whole infrastructure
# in the best case you can leave all other files unmodified

variable "project_abbreviation" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Short, stable project identifier used in resource names and tags. Keep this small and memorable because it becomes part of every AWS resource name, which affects readability more than cost."
}

variable "environment" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Environment label such as dev, test, or prod. This is a naming and safety boundary, not a billing control, but it helps avoid accidentally mixing resources across stages and makes later cleanup much easier."
}

variable "location" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "AWS region where the stack is deployed, for example eu-central-1. Region choice affects latency, service availability, and often the real monthly bill, so keep deployments close to users but avoid duplicating regions unless you need to."
}

variable "location_abbreviation" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Short region shorthand used in resource names. This does not change AWS behavior, but it keeps names readable and consistent across modules and environments."
}

# DYNAMODB CONFIG
variable "database_table_name" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Exact DynamoDB table name. This should be treated as a long-lived identifier because renaming a table later usually means creating a new one and moving data. The table itself is low-cost, but keeping the name stable reduces migration work."
}

variable "partition_key_name" {
  type        = string
  default     = "PLEASE CHANGE"
  description = "Primary partition key attribute for the DynamoDB table. This choice affects access patterns, item grouping, and cost efficiency because DynamoDB pricing is driven by how many reads and writes you perform and how large the items are."
}

variable "read_capacity" {
  type        = number
  default     = 25
  description = "Provisioned read capacity units for the DynamoDB table. The free tier includes 25 RCU in provisioned mode, so keeping this at or below 25 helps you stay inside the monthly free allowance unless your workload grows."
}

variable "write_capacity" {
  type        = number
  default     = 25
  description = "Provisioned write capacity units for the DynamoDB table. The free tier includes 25 WCU in provisioned mode, so keeping this at or below 25 is the safest way to avoid surprise write charges during low-volume use."
}

variable "log_retention_days" {
  type        = number
  default     = 3
  description = "CloudWatch Logs retention for the Lambda function in days. Short retention keeps storage from accumulating over time, which matters because logs are usually cheap per GB but can become an unnoticed recurring cost if left forever."
}
