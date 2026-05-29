provider "aws" {
  region = "us-east-1"
}

module "profiles_table" {
  source = "../../modules/profiles_table"

  table_name = "avana-profiles"
}

module "profile_photos_bucket" {
  source = "../../modules/profile_photos_bucket"

  bucket_name = "avana-profile-photos-dev"
}

module "create_profile_lambda_role" {
  source = "../../modules/lambda_role"

  role_name = "avana-create-profile-lambda-role"

  policy_statements = [
    {
      Effect = "Allow"
      Action = [
        "dynamodb:PutItem"
      ]
      Resource = module.profiles_table.table_arn
    },
    {
      Effect = "Allow"
      Action = [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ]
      Resource = "*"
    }
  ]
}

module "notification_lambda_role" {
  source = "../../modules/lambda_role"

  role_name = "avana-notification-lambda-role"

  policy_statements = [
    {
      Effect = "Allow"
      Action = [
        "ses:SendEmail",
        "ses:SendRawEmail"
      ]
      Resource = "*"
    },
    {
      Effect = "Allow"
      Action = [
        "execute-api:ManageConnections"
      ]
      Resource = "*"
    },
    {
      Effect = "Allow"
      Action = [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ]
      Resource = "*"
    }
  ]
}

module "create_profile_lambda" {
  source = "../../modules/lambda"

  function_name = "avana-create-profile"
  role_arn      = module.create_profile_lambda_role.role_arn
  handler       = "index.handler"
  runtime       = "nodejs20.x"
  zip_path      = "${path.module}/lambda/create-profile.zip"

  environment_variables = {
    PROFILES_TABLE = module.profiles_table.table_name
  }
}

module "notification_lambda" {
  source = "../../modules/lambda"

  function_name = "avana-notification-handler"
  role_arn      = module.notification_lambda_role.role_arn
  handler       = "index.handler"
  runtime       = "nodejs20.x"
  zip_path      = "${path.module}/lambda/notification-handler.zip"
}

module "cognito" {
  source = "../../modules/cognito"

  user_pool_name                = "avana-users"
  client_name                   = "avana-mobile-client"
  post_confirmation_lambda_arn  = module.create_profile_lambda.lambda_arn
}

resource "aws_lambda_permission" "allow_cognito_create_profile" {
  statement_id  = "AllowCognitoInvokeCreateProfile"
  action        = "lambda:InvokeFunction"
  function_name = module.create_profile_lambda.function_name
  principal     = "cognito-idp.amazonaws.com"
  source_arn    = module.cognito.user_pool_arn
}

module "eventbridge" {
  source = "../../modules/eventbridge"

  event_bus_name           = "avana-events"
  notification_lambda_arn  = module.notification_lambda.lambda_arn
}

resource "aws_lambda_permission" "allow_eventbridge_success" {
  statement_id  = "AllowEventBridgeInvokeSuccess"
  action        = "lambda:InvokeFunction"
  function_name = module.notification_lambda.function_name
  principal     = "events.amazonaws.com"
  source_arn    = module.eventbridge.verification_success_rule_arn
}

resource "aws_lambda_permission" "allow_eventbridge_failed" {
  statement_id  = "AllowEventBridgeInvokeFailed"
  action        = "lambda:InvokeFunction"
  function_name = module.notification_lambda.function_name
  principal     = "events.amazonaws.com"
  source_arn    = module.eventbridge.verification_failed_rule_arn
}

module "ecs_cluster" {
  source = "../../modules/ecs_cluster"

  cluster_name = "avana-cluster"
}

module "api_gateway" {
  source = "../../modules/api_gateway"

  api_name = "avana-api"
}