<!-- BEGIN_TF_DOCS -->

# tf-mod-aws-iam-key-rotation

## Description

This module will create an IAM policy with permissions to rotate keys for the user the policy is assigned to.

The users in an AWS account are data sourced via terraform.

The IAM user policy attachment resource loops through the iam users in the data source and attaches the iam key rotation policy.

### Additional Information

When new users are created in the AWS account, they will not automatically receive the IAM key rotation policy. The terraform pipeline when run afterwards, will pick up the newly added user(s), and attach the IAM key rotation policy for each new user.

### Bugs and Known Issues

n/a

## Authors

Graham Geary

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_iam_policy.iam_key_rotation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_user_policy_attachment.iam_key_rotation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/caller_identity) | data source |
| [aws_iam_policy_document.iam_key_rotation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_users.users](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_users) | data source |

## Inputs

No inputs.

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_aws_iam_users"></a> [aws\_iam\_users](#output\_aws\_iam\_users) | n/a |

## Documentation Creation

This documentation is created with the tool `terraform-docs`. By default all files with the .tf-suffix are used in the given directory.
To include additional documentation add them to the terrafrom-docs configuration file `.terraform-docs.yml`, which is located in the root directory of the module. Valid formats are markdown and hcl. Each additional documentation file has to be included as shown in the example below.

    {{ include "docs/remarks.md" }}

To generate the complete documentation use the option -c

    terraform-docs -c .terraform-docs.yml --output-file README.md .
<!-- END_TF_DOCS -->
