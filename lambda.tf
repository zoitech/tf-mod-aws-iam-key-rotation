data "archive_file" "python_lambda_package" {
  type        = "zip"
  source_file = "${path.module}/lambda/lambda_function.py"
  output_path = "iam_key_rotation.zip"
}

/*
  Create the lambda function
*/

resource "aws_lambda_function" "iam_key_rotation_lambda" {
  count         = var.enable_aws_iam_key_rotation ? 1 : 0
  function_name = "iam_key_rotation"

  filename         = "iam_key_rotation.zip"
  source_code_hash = data.archive_file.python_lambda_package.output_base64sha256
  role             = aws_iam_role.lambda_role[0].arn
  runtime          = "python3.13"
  handler          = "lambda_function.lambda_handler"
  timeout          = 10
}
