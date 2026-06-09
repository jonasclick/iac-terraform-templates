resource "aws_dynamodb_table" "table" {
  name         = var.database_table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = var.partition_key_name

  attribute {
    name = var.partition_key_name
    type = "S"
  }

  server_side_encryption {
    enabled = true
  }
}
