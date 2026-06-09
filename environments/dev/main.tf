data "archive_file" "lambda_package" {
  type        = "zip"
  source_file = "${path.module}/../../modules/lambda_function/handler.js"
  output_path = "${path.module}/.terraform/lambda_function.zip"
}

module "dynamodb" {
  source = "../../modules/dynamodb"

  project_abbreviation  = var.project_abbreviation
  environment           = var.environment
  location              = var.location
  location_abbreviation = var.location_abbreviation

  database_table_name = var.database_table_name
  partition_key_name  = var.partition_key_name
  read_capacity       = var.read_capacity
  write_capacity      = var.write_capacity
}

module "lambda_function" {
  source = "../../modules/lambda_function"

  project_abbreviation  = var.project_abbreviation
  environment           = var.environment
  location              = var.location
  location_abbreviation = var.location_abbreviation

  function_package_path = data.archive_file.lambda_package.output_path
  function_package_hash = data.archive_file.lambda_package.output_base64sha256
  table_name            = module.dynamodb.table_name
  table_arn             = module.dynamodb.table_arn
  log_retention_days    = var.log_retention_days
}
