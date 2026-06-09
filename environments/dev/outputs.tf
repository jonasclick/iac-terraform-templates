output "lambda_function_url" {
  value       = module.lambda_function.function_url
  description = "The public URL for the deployed Lambda function."
}
