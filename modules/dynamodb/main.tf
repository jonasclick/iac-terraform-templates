resource "aws_dynamodb_table" "table" {
  name           = var.database_table_name
  billing_mode   = "PROVISIONED"
  hash_key       = var.partition_key_name
  read_capacity  = var.read_capacity
  write_capacity = var.write_capacity

  attribute {
    name = var.partition_key_name
    type = "S"
  }

  server_side_encryption {
    enabled = true
  }
}
