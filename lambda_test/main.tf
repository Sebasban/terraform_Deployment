terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
    archive = { source = "hashicorp/archive", version = "~> 2.4" }
  }
}

provider "aws" {
  region = var.aws_region
  profile = var.aws_profile
}

locals {
  build_dir = "${path.module}/build"
  # Si arquitecturas incluye "arm64", usamos el ARN arm64; si no, x86_64
  # pandas_layer_arn_selected = contains(var.lambda_architectures, "x86_64") ?
  pandas_layer_arn_selected = var.pandas_layer_arn
}

# Empaquetado (ZIP) de cada función
data "archive_file" "hello_zip" {
  type        = "zip"
  source_dir  = "${path.module}/functions/hello"
  output_path = "${local.build_dir}/hello.zip"
}

data "archive_file" "process_zip" {
  type        = "zip"
  source_dir  = "${path.module}/functions/process"
  output_path = "${local.build_dir}/process.zip"
}

# Rol básico para Lambda
resource "aws_iam_role" "lambda_exec" {
  name = var.iam_role_name
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action = "sts:AssumeRole",
      Effect = "Allow",
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "basic_logs" {
  role       = aws_iam_role.lambda_exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# -------- Lambda: hello --------
resource "aws_lambda_function" "hello" {
  function_name = var.hello_name
  role          = aws_iam_role.lambda_exec.arn

  filename         = data.archive_file.hello_zip.output_path
  source_code_hash = data.archive_file.hello_zip.output_base64sha256

  handler       = var.hello_handler
  runtime       = "python3.12"
  architectures = var.lambda_architectures

  memory_size = var.hello_memory
  timeout     = var.hello_timeout

  # Adjunta el Layer administrado por AWS con pandas
  layers = [local.pandas_layer_arn_selected]

  environment {
    variables = var.hello_environment
  }
}

# -------- Lambda: process --------
resource "aws_lambda_function" "process" {
  function_name = var.process_name
  role          = aws_iam_role.lambda_exec.arn

  filename         = data.archive_file.process_zip.output_path
  source_code_hash = data.archive_file.process_zip.output_base64sha256

  handler       = var.process_handler
  runtime       = "python3.12"
  architectures = var.lambda_architectures

  memory_size = var.process_memory
  timeout     = var.process_timeout

  layers = [local.pandas_layer_arn_selected]

  environment {
    variables = var.process_environment
  }
}
