data "aws_caller_identity" "current" {}

data "aws_iam_users" "users" {}

# IAM policy elements: Variables and tags
# https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_variables.html
# To escape the policy variable (and not have terraform pick it up as a terraform variable), place an extra "$" symbol before the variable
# e.g. ${aws:username} --> $${aws:username}
data "aws_iam_policy_document" "iam_key_rotation" {
  statement {
    sid    = "ManageOwnAccessKeys"
    effect = "Allow"
    actions = [
      "iam:DeleteAccessKey",
      "iam:UpdateAccessKey",
      "iam:GetUser",
      "iam:TagUser",
      "iam:CreateAccessKey",
      "iam:ListAccessKeys",
      "iam:GetAccessKeyLastUsed"
    ]

    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/$${aws:username}",
    ]
  }
}

resource "aws_iam_policy" "iam_key_rotation" {
  count  = var.enable_aws_iam_key_rotation ? 1 : 0
  name   = "ManageOwnAccessKeys"
  path   = "/"
  policy = data.aws_iam_policy_document.iam_key_rotation.json
}
