variable "region" {
  description = "AWS region"
  default     = "us-east-1"
}

provider "aws" {
  region = var.region
}

module "lambda_serverless_connect" {
  source         = "./modules/lambda"
  function_name  = "serverless_connect"
  handler        = "index.handler"
  runtime        = "nodejs18.x"
  filename       = "${path.module}/lambda.zip"
  lambda_role_name = "lambda_exec_role"
}

module "api_gateway_serverless_connect" {
  source               = "./modules/api_gateway"
  api_name             = "ServerlessConnectAPI"
  api_description      = "API Gateway for Lambda serverless connect"
  path_part            = "connect"
  lambda_invoke_arn    = module.lambda_serverless_connect.lambda_invoke_arn
  lambda_function_name = module.lambda_serverless_connect.lambda_function_name
  stage_name           = "prod"
}
output "api_invoke_url" {
  value = "${module.api_gateway_serverless_connect.api_name}.execute-api.${var.region}.amazonaws.com/${module.api_gateway_serverless_connect.stage_name}/${module.api_gateway_serverless_connect.path_part}"
}