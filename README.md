# tf-mod-aws-iam-key-rotation

## Description

This module will create an IAM policy with permissions to rotate keys for the user the policy is assigned to.
Module creates lambda function as well, which will automatically attach policy to users on scheduler base.

### Additional Information

When new users are created in the AWS account, they will not automatically receive the IAM key rotation policy. Lambda function will be automatically triggered once a day and will attach key rotation policy to users.

### To reference a tagged version

Please refer to [CHANGELOG.md](CHANGELOG.md) for the latest release.

```hcl
module "iam_key_rotation" {
  source            = "git::https://git.zoi.de/generic/tf-modules/tf-mod-aws-iam-key-rotation.git?ref=2.1.0"
  account_alias     = "ak-project-name"
  region            = "eu-central-1"
}
```

### Bugs and Known Issues

n/a

## Authors

Graham Geary, Aleksandr Gayvoronskiy

<!-- BEGIN_AUTOMATED_TF_DOCS_BLOCK -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.4 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_archive"></a> [archive](#provider\_archive) | n/a |
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_cloudwatch_event_rule.iam_key_rotation_lambda](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_event_rule) | resource |
| [aws_cloudwatch_event_target.lambda_function_target](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_event_target) | resource |
| [aws_iam_policy.iam_key_rotation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_policy.lambda_iam](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_policy.lambda_logging](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_role.lambda_role](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.basic_exec](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.basic_logging](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_lambda_function.iam_key_rotation_lambda](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_function) | resource |
| [aws_lambda_permission.allow_cloudwatch](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_permission) | resource |

## Inputs

No inputs.

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_aws_iam_users"></a> [aws\_iam\_users](#output\_aws\_iam\_users) | n/a |
<!-- END_AUTOMATED_TF_DOCS_BLOCK -->
