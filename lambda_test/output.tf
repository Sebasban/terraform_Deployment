output "hello_lambda_arn"   { value = aws_lambda_function.hello.arn }
output "process_lambda_arn" { value = aws_lambda_function.process.arn }
output "lambda_role_arn"    { value = aws_iam_role.lambda_exec.arn }
output "pandas_layer_used"  { value = local.pandas_layer_arn_selected }
