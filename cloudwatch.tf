/*
  Create cron event with cloudwatch
*/

resource "aws_lambda_permission" "allow_cloudwatch" {
    statement_id = "AllowExecutionFromCloudWatch"
    action = "lambda:InvokeFunction"
    function_name = aws_lambda_function.iam_key_rotation_lambda.function_name
    principal = "events.amazonaws.com"
    source_arn = aws_cloudwatch_event_rule.iam_key_rotation-lambda.arn
}

resource "aws_cloudwatch_event_rule" "iam_key_rotation_lambda" {
  name                  = "run-lambda-function"
  description           = "Schedule lambda function"
  schedule_expression   = "rate(1 day)"
}

resource "aws_cloudwatch_event_target" "lambda_function_target" {
  target_id = "lambda-function-target"
  rule      = aws_cloudwatch_event_rule.iam_key_rotation_lambda.name
  arn       = aws_lambda_function.iam_key_rotation_lambda.arn
}
