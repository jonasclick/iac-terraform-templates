# IaC Templates

This repository contains Terraform templates for quickly bootstrapping simple backend infrastructure for indie software projects.

The goal is to keep each template:

- small and easy to understand
- cheap to run
- quick to deploy with a single `terraform apply`
- driven mostly by variables in one environment file

## Design Principles

Each template is built around the same idea:

1. Put most configuration in one environment-level `variables.tf`.
2. Pass those values through the stack with minimal duplication.
3. Keep resource naming consistent and predictable.
4. Prefer managed identity and serverless or consumption-based services where possible.
5. Make the architecture easy to copy, adjust, and reuse for a new project.

This repository is intended as a starting point for new backend deployments, not as a highly abstracted enterprise platform.

## Repository Structure

- `modules/`: reusable Terraform modules for individual building blocks
- `environments/dev/`: one complete environment template that composes the modules into a working backend

The `environments/dev/variables.tf` file is the main place where project-specific values are intended to be changed.

## Available Templates

The templates in this repository are organized by Git branch.

Current branches:

- `aws/backend-with-dynamodb-and-lambda`: AWS backend template using a Lambda function, DynamoDB, and serverless-friendly defaults
- `azure/backend-with-cosmosdb-and-azfunctionapp`: Azure backend template using a Linux Azure Function App, Azure Cosmos DB for NoSQL, a storage account, and a consumption App Service Plan

## Current Template Shape

The AWS template currently provisions:

- a Lambda function
- a DynamoDB table using on-demand billing
- an IAM role and policy for Lambda access to CloudWatch Logs and DynamoDB
- a small deployment artifact package for the Lambda handler

The stack is designed to stay simple and low-cost while still supporting an authenticated backend API pattern.

## How To Use

1. Check out the branch for the template you want to use.
2. Update the values in `environments/dev/variables.tf`.
3. Run `terraform init` in the environment directory.
4. Run `terraform plan` and review the result.
5. Run `terraform apply` to deploy the backend.

## Notes

- The repository is intentionally opinionated about naming and structure so that new projects can be created quickly.
- Each branch can represent a different infrastructure pattern while following the same variable-driven approach.
