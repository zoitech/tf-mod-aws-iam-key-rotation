/*
  Create cron event with cloudwatch
*/

resource "aws_lambda_permission" "allow_cloudwatch" {
  count         = var.enable_aws_iam_key_rotation ? 1 : 0
  statement_id  = "AllowExecutionFromCloudWatch"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.iam_key_rotation_lambda[0].function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.iam_key_rotation_lambda[0].arn
}

resource "aws_cloudwatch_event_rule" "iam_key_rotation_lambda" {
  count               = var.enable_aws_iam_key_rotation ? 1 : 0
  name                = "run-lambda-function"
  description         = "Schedule lambda function"
  schedule_expression = "rate(1 day)"
}

resource "aws_cloudwatch_event_target" "lambda_function_target" {
  count     = var.enable_aws_iam_key_rotation ? 1 : 0
  target_id = "lambda-function-target"
  rule      = aws_cloudwatch_event_rule.iam_key_rotation_lambda[0].name
  arn       = aws_lambda_function.iam_key_rotation_lambda[0].arn
}
