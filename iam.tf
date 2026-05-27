/*
  Create policy for lambda function
*/

resource "aws_iam_policy" "lambda_iam" {
  count = var.enable_aws_iam_key_rotation ? 1 : 0
  name  = "iam-key-rotation-lambda-iam"

  description = "IAM Key Rotation Lambda IAM policy"
  policy      = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "iam:ListUsers",
                "iam:AttachUserPolicy"
            ],
            "Resource": "arn:aws:iam::*:user/*"
        }
    ]
}
EOF
}

resource "aws_iam_policy" "lambda_logging" {
  count = var.enable_aws_iam_key_rotation ? 1 : 0
  name  = "iam-key-rotation-lambda-logging"

  description = "IAM Key Rotation Lambda Logging policy"
  policy      = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [
      {
          "Effect": "Allow",
          "Action": [
              "logs:CreateLogGroup",
              "logs:CreateLogStream",
              "logs:PutLogEvents",
              "logs:TagResource",
              "logs:ListTagsForResource"
          ],
          "Resource": "arn:aws:logs:*:*:*"
      }
      ]
}
EOF
}

/*
  Create role for lambda function
*/

resource "aws_iam_role" "lambda_role" {
  count = var.enable_aws_iam_key_rotation ? 1 : 0
  name  = "iam-key-rotation-lambda-role"

  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      },
      "Effect": "Allow",
      "Sid": ""
    }
  ]
}
EOF
}


/*
  Attach policy to role for lambda function
*/

resource "aws_iam_role_policy_attachment" "basic_exec" {
  count      = var.enable_aws_iam_key_rotation ? 1 : 0
  role       = aws_iam_role.lambda_role[0].name
  policy_arn = aws_iam_policy.lambda_iam[0].arn
}

resource "aws_iam_role_policy_attachment" "basic_logging" {
  count      = var.enable_aws_iam_key_rotation ? 1 : 0
  role       = aws_iam_role.lambda_role[0].name
  policy_arn = aws_iam_policy.lambda_logging[0].arn
}
