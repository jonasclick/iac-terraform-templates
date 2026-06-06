# Azure Backend Template

This environment contains the current Azure backend template for the repository.

It is intentionally minimal and is meant to provide a cheap, quick-to-deploy backend foundation for a new project.

## What It Creates

The environment composes the following resources:

- resource group
- Azure Storage Account
- Linux Consumption App Service Plan
- Linux Function App
- Azure Cosmos DB account
- Cosmos DB SQL database
- Cosmos DB SQL container
- Cosmos DB SQL role assignment for the Function App managed identity

## How The Stack Fits Together

- `environments/dev/variables.tf` is the main configuration surface.
- `environments/dev/main.tf` passes those values into the modules.
- Each module handles one resource type and keeps the naming convention consistent.
- The Function App uses managed identity and receives Cosmos DB connection details through outputs.

## Authentication And Access

The template is set up so the backend can support authentication without introducing extra infrastructure:

- the Function App uses Easy Auth as the front door
- the Function App uses a system-assigned managed identity
- Cosmos DB access is granted through Cosmos DB SQL RBAC

## Cost-Oriented Choices

This template prefers lower-cost defaults where possible:

- Azure Functions on a consumption plan
- Cosmos DB serverless / free-tier oriented setup
- minimal resource count
- no extra networking or gateway components

## Configuration

The main values you are expected to change live in `environments/dev/variables.tf`:

- `project_abbreviation`
- `environment`
- `location`
- `location_abbreviation`
- `database_container_name`
- `partition_key_paths`

## Branch

This environment currently lives on:

- `azure/backend-with-cosmosdb-and-azfunctionapp`

