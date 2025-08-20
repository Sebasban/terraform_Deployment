# Región
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "aws_profile" { 
    type = string 
    default = "acme-sandbox" 
}

# Rol IAM
variable "iam_role_name" {
  type    = string
  default = "tf-python-lambdas-exec"
}

# Arquitectura de las Lambdas: ["x86_64"]
variable "lambda_architectures" {
  type    = list(string)
  default = ["x86_64"]
}

# --- ARNs del Layer (AWS SDK for pandas) ---
# us-east-1, Python 3.12, x86_64
variable "pandas_layer_arn" {
  type    = string
  # Actualiza con la última versión si cambia
  default = "arn:aws:lambda:us-east-1:336392948345:layer:AWSSDKPandas-Python312:18"
}

# -------- Config Lambda: hello --------
variable "hello_name"    { 
    type = string 
    default = "tf-hello" 
}
variable "hello_handler" { 
    type = string 
    default = "main.handler" 
}
variable "hello_memory"  { 
    type = number 
    default = 256 
}
variable "hello_timeout" { 
    type = number 
    default = 10 
}
variable "hello_environment" {
  type = map(string)
  default = { STAGE = "dev" }
}

# -------- Config Lambda: process --------
variable "process_name"    { 
    type = string 
    default = "tf-process" 
}
variable "process_handler" { 
    type = string 
    default = "main.handler" 
}
variable "process_memory"  { 
    type = number 
    default = 512
}
variable "process_timeout" { 
    type = number 
    default = 15 
}
variable "process_environment" {
  type = map(string)
  default = { STAGE = "dev", MODE = "fast" }
}
