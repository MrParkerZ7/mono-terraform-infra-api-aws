variable "api_name" {}
variable "api_description" {}
variable "path_part" {}
variable "lambda_invoke_arn" {}
variable "lambda_function_name" {}
variable "stage_name" {
  default = "prod"
}
