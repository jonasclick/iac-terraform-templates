data "aws_iam_policy_document" "assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "lambda" {
  name               = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-lambda01"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

data "aws_iam_policy_document" "lambda_policy" {
  statement {
    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]
    resources = ["arn:aws:logs:*:*:*"]
  }

  statement {
    actions = [
      "dynamodb:GetItem",
      "dynamodb:PutItem",
      "dynamodb:UpdateItem",
      "dynamodb:DeleteItem",
      "dynamodb:Query",
      "dynamodb:Scan"
    ]
    resources = [
      var.table_arn,
      "${var.table_arn}/index/*"
    ]
  }
}

resource "aws_iam_role_policy" "lambda_inline" {
  name   = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-lambda01-policy"
  role   = aws_iam_role.lambda.id
  policy = data.aws_iam_policy_document.lambda_policy.json
}

resource "aws_lambda_function" "func" {
  function_name = "${var.environment}-${var.location_abbreviation}-${var.project_abbreviation}-lambda01"
  role          = aws_iam_role.lambda.arn
  architectures = ["arm64"]
  runtime       = "nodejs24.x"
  handler       = "handler.handler"

  filename         = var.function_package_path
  source_code_hash = var.function_package_hash

  environment {
    variables = {
      TABLE_NAME = var.table_name
    }
  }
}

resource "aws_cloudwatch_log_group" "lambda" {
  name              = "/aws/lambda/${aws_lambda_function.func.function_name}"
  retention_in_days = var.log_retention_days
}

resource "aws_lambda_function_url" "lambda_url" {
  function_name      = aws_lambda_function.func.function_name
  authorization_type = "NONE"
}
