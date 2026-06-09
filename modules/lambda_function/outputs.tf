output "function_name" {
  value       = aws_lambda_function.func.function_name
  description = "The Lambda function name."
}

output "function_arn" {
  value       = aws_lambda_function.func.arn
  description = "The Lambda function ARN."
}
