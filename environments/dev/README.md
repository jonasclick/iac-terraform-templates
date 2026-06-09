# AWS Backend Template

This environment contains the current AWS backend template for the repository.

It is intentionally minimal and is meant to provide a cheap, quick-to-deploy backend foundation for a new project.

## What It Creates

The environment composes the following resources:

- Lambda function
- IAM role and inline policy for the Lambda execution role
- DynamoDB table with on-demand billing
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

## Cost-Oriented Choices

This template prefers lower-cost defaults where possible:

- Lambda on the pay-per-use model
- DynamoDB on-demand billing
- minimal resource count
- no VPC, NAT gateway, or extra networking components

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
