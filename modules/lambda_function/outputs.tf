output "function_name" {
  value       = aws_lambda_function.func.function_name
  description = "The Lambda function name."
}

output "function_arn" {
  value       = aws_lambda_function.func.arn
  description = "The Lambda function ARN."
}

output "function_url" {
  value       = aws_lambda_function_url.lambda_url.function_url
  description = "The Lambda function URL."
}
