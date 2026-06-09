# AWS Backend Template

This environment contains the current AWS backend template for the repository.

It is intentionally minimal and is meant to provide a cheap, quick-to-deploy backend foundation for a new project.

## What It Creates

The environment composes the following resources:

- Lambda function
- IAM role and inline policy for the Lambda execution role
- DynamoDB table with provisioned capacity
- Lambda Function URL for direct HTTPS access
- CloudWatch log group with explicit retention
- Deployment artifact for the Lambda handler

## How The Stack Fits Together

- `environments/dev/variables.tf` is the main configuration surface.
- `environments/dev/main.tf` passes those values into the modules.
- Each module handles one resource type and keeps the naming convention consistent.
- The Lambda uses environment variables to receive its DynamoDB table name.

## Authentication And Access

The template is set up to keep credentials out of the application code:

- the Lambda function uses an IAM execution role
- the Lambda function gets direct access to DynamoDB through an IAM policy
- DynamoDB uses server-side encryption by default
- the Lambda function is exposed through a Function URL instead of API Gateway
- CloudWatch logs are retained for only a few days by default

## Cost-Oriented Choices

This template prefers lower-cost defaults where possible:

- Lambda on the pay-per-use model
- Lambda on `arm64`
- DynamoDB provisioned mode capped at the free-tier-friendly `25/25` baseline
- minimal resource count
- no VPC, NAT gateway, or extra networking components

## Free Tier And Rough Usage Limits

AWS pricing changes over time, so treat these as the current rough limits rather than a guarantee:

- AWS Lambda free tier includes `1,000,000` requests per month and `400,000 GB-seconds` of compute time per month.
- For DynamoDB, the always-free tier includes `25 GB` of storage and `25 RCU / 25 WCU` in provisioned mode.
- The `200M requests/month` figure applies to the provisioned-capacity free tier and depends on item size and access pattern.
- This template now uses DynamoDB `PROVISIONED` mode with `25/25` defaults so it can stay inside the free tier more predictably.
- Lambda Function URLs avoid API Gateway costs.
- CloudWatch log retention is capped to keep log storage from accumulating.

## Configuration

The main values you are expected to change live in `environments/dev/variables.tf`:

- `project_abbreviation`
- `environment`
- `location`
- `location_abbreviation`
- `database_table_name`
- `partition_key_name`

## Branch

This environment currently lives on:

- `aws/backend-with-dynamodb-and-lambda`
